import os
import ctypes
import re
import shutil
import vitis


def short_path(path):
    buffer = ctypes.create_unicode_buffer(32768)
    length = ctypes.windll.kernel32.GetShortPathNameW(path, buffer, len(buffer))
    if length == 0 or length >= len(buffer):
        raise OSError(f"Could not resolve a Windows short path for: {path}")
    return buffer.value


script_dir = os.path.dirname(os.path.abspath(__file__))
fpga_dir = os.path.dirname(script_dir)
workspace_dir = os.environ.get(
    "RADAR_VITIS_WORKSPACE",
    os.path.join(script_dir, "radar_workspace_vitis"),
)
workspace = os.path.abspath(workspace_dir)
xsa_path = os.environ.get(
    "RADAR_XSA",
    os.path.join(fpga_dir, "vivado", "radar_vivado_project", "radar_hardware.xsa"),
)
# Vitis 2024.2's XSA target discovery fails when the XSA is passed via its
# Windows 8.3 short path; keep the canonical long path for hardware metadata.
xsa = os.path.abspath(xsa_path)
app_source_dir = short_path(os.path.join(script_dir, "app_src"))
driver_source_dir = short_path(os.path.join(fpga_dir, "ps"))
platform_source_dir = os.path.join(
    os.environ.get("RADAR_VITIS_HOME", os.environ.get("XILINX_VITIS", "")),
    "data", "embeddedsw", "lib", "sw_apps", "lwip_udp_perf_server", "src",
)

if not os.path.isfile(xsa):
    raise FileNotFoundError(f"Vivado XSA is missing: {xsa}")

client = vitis.create_client()
client.set_workspace(path=workspace)

platform_xpfm = os.path.join(
    workspace,
    "radar_platform",
    "export",
    "radar_platform",
    "radar_platform.xpfm",
)
if os.path.isfile(platform_xpfm):
    # Reuse a platform already generated in this workspace (e.g. by the
    # diagnostic flow) instead of asking Vitis to recreate the same component.
    platform = client.get_component(name="radar_platform")
else:
    # Vitis 2024.2 needs processor discovery before accepting a hardware XSA.
    client.get_processor_os_list(xsa=xsa)
    platform = client.create_platform_component(
        name="radar_platform",
        hw_design=xsa,
        cpu="ps7_cortexa9_0",
        os="standalone",
        domain_name="standalone_a9_0",
        generate_dtb=False,
    )
domain = platform.get_domain(name="standalone_a9_0")
if "lwip220" not in [library["name"] for library in domain.get_libs()]:
    domain.set_lib(lib_name="lwip220")
platform.build()

# Vitis 2024.2 ships an RTL8211E-only speed decoder. The Zybo Z7-10 fitted
# here reports RTL8211F (ID2 0xc916), so use the project's maintained PHY
# implementation when building this generated BSP. Keep the vendor tree
# untouched and patch only the workspace copy.
phy_source = os.path.join(
    fpga_dir,
    "vitis", "radar_bsp", "ps7_cortexa9_0", "libsrc", "lwip220_v1_1",
    "src", "lwip-2.2.0", "contrib", "ports", "xilinx", "netif",
    "xemacpsif_physpeed.c",
)
if not os.path.isfile(phy_source):
    raise FileNotFoundError("Maintained RTL8211F PHY driver is missing: " + phy_source)
generated_phy = None
platform_component_path = os.path.join(workspace, "radar_platform")
for root, _dirs, files in os.walk(platform_component_path):
    if "xemacpsif_physpeed.c" in files:
        generated_phy = os.path.join(root, "xemacpsif_physpeed.c")
        if "bsp" in root.lower():
            break
if not generated_phy:
    raise FileNotFoundError("Generated lwIP PHY source was not found in " + platform_component_path)
with open(phy_source, "r", encoding="utf-8") as source_file:
    maintained_text = source_file.read()
with open(generated_phy, "r", encoding="utf-8") as source_file:
    generated_text = source_file.read()
if "phy_identity == 0xc916" not in generated_text or "0x0a43" not in generated_text:
    function_start = "static u32_t get_Realtek_phy_speed("
    function_end = "\n#define ADIN1300_PHY_CTRL1"
    maintained_start = maintained_text.index(function_start)
    maintained_end = maintained_text.index(function_end, maintained_start)
    generated_start = generated_text.index(function_start)
    generated_end = generated_text.index(function_end, generated_start)
    generated_text = (generated_text[:generated_start]
                      + maintained_text[maintained_start:maintained_end]
                      + generated_text[generated_end:])
    with open(generated_phy, "w", encoding="utf-8", newline="\n") as source_file:
        source_file.write(generated_text)
    print("PATCHED RTL8211F PHY driver in generated lwIP BSP")
    platform.build()
else:
    print("RTL8211F PHY driver already present in generated lwIP BSP")

if not os.path.isfile(platform_xpfm):
    # Locate the generated XPFM if Vitis chooses a slightly different export folder.
    for root, _dirs, files in os.walk(os.path.join(workspace, "radar_platform")):
        if "radar_platform.xpfm" in files:
            platform_xpfm = os.path.join(root, "radar_platform.xpfm")
            break
if not os.path.isfile(platform_xpfm):
    raise FileNotFoundError("Vitis platform build did not produce radar_platform.xpfm")

app_component_path = os.path.join(workspace, "radar_ps_app")
if os.path.isfile(os.path.join(app_component_path, "src", "app.yaml")):
    app = client.get_component(name="radar_ps_app")
else:
    app = client.create_app_component(
        name="radar_ps_app",
        platform=platform_xpfm,
        domain="standalone_a9_0",
        template="empty_application",
    )
if not os.path.isfile(os.path.join(platform_source_dir, "platform.c")):
    raise FileNotFoundError("Vitis lwIP platform support source was not found: " + platform_source_dir)
app_source_dir_in_cmp = os.path.join(app.component_location, "src")
for source_name in ("main.c", "platform_config.h"):
    shutil.copy2(os.path.join(app_source_dir, source_name), app_source_dir_in_cmp)
for source_name in ("radar_driver.c", "radar_driver.h"):
    shutil.copy2(os.path.join(driver_source_dir, source_name), app_source_dir_in_cmp)
shutil.copy2(os.path.join(platform_source_dir, "platform.c"),
             os.path.join(app_source_dir_in_cmp, "radar_lwip_platform.c"))
shutil.copy2(os.path.join(platform_source_dir, "platform.h"), app_source_dir_in_cmp)

# Keep the standalone application CMake source list in sync with copied files.
user_config = os.path.join(app_source_dir_in_cmp, "UserConfig.cmake")
with open(user_config, "r", encoding="utf-8") as config_file:
    config_text = config_file.read()
new_sources = ('set(USER_COMPILE_SOURCES\n"main.c"\n"radar_driver.c"\n'
               '"radar_lwip_platform.c"\n)')
config_text, replaced = re.subn(
    r"(?ms)^set\(USER_COMPILE_SOURCES\s*\n.*?^\)",
    new_sources,
    config_text,
    count=1,
)
if replaced != 1:
    raise RuntimeError("Vitis application source list was not in the expected form")
with open(user_config, "w", encoding="utf-8", newline="\n") as config_file:
    config_file.write(config_text)

app.build()
app_elf = os.path.join(workspace, "radar_ps_app", "build", "radar_ps_app.elf")
if not os.path.isfile(app_elf):
    raise RuntimeError("Vitis did not produce the PS application ELF: " + app_elf)

print(f"VITIS_PLATFORM_PASS {platform_xpfm}")
print(f"VITIS_APP_PASS {app_elf}")
vitis.dispose()


