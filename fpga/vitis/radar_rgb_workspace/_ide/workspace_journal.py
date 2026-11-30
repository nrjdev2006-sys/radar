# 2026-11-30T14:25:43.535158400
import vitis

client = vitis.create_client()
client.set_workspace(path="radar_rgb_workspace")

platform = client.create_platform_component(name = "radar_platform",hw_design = "$COMPONENT_LOCATION/../../../../../ZYNQ-R~1/fpga/vivado/RADAR_~2/RADAR_~1.XSA",os = "standalone",cpu = "ps7_cortexa9_0",domain_name = "standalone_a9_0")

vitis.dispose()

