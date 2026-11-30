# Known-good FPGA reload bundle

These are copied outputs from the project build that completed a successful dashboard run (1,257 replies, zero timeouts, sample 40 / 299.792 m). The .bit and .elf copies are kept separate from the normal build locations so later rebuilds cannot overwrite this bundle.

- adar_system_wrapper.bit — programmable logic configuration
- adar_ps_app.elf — Zynq processing-system application
- ps7_init.tcl — required PS clock/DDR initialization for this JTAG sequence
- un_known_good_jtag.tcl — loader that uses only the files in this folder

SHA-256:
- bit: 442A570E717FD924B9781BE239D682D0D405B207E736F563E504D42ABEFA89B4
- ELF: B26142BAE00B93806695E7678298867C077F6C85D8122D0D1567AD892E7D6B64
- PS init: 126A7277430F44F331D35EAFCFA15FC74826A8DCF979EF20F0C30781CA002124

To reload, start D:\Vivado\2024.2\bin\hw_server.bat, then run D:\Vivado\2024.2\xsct-trim\bin\xsct.bat with this folder's un_known_good_jtag.tcl. The board's Ethernet application uses 192.168.1.10:5005.

The .bit and .elf are the two payload outputs. A complete cold JTAG reload also needs the PS initialization script and the Vivado hardware-server/XSCT tools; using this bundle's Tcl handles that setup. The returned range is from synthetic IQ test data, not RF capture.
