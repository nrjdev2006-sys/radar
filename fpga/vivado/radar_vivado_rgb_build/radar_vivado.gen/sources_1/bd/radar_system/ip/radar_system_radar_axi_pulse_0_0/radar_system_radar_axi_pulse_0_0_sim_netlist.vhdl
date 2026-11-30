-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Mon Nov 30 15:01:12 2026
-- Host        : DESKTOP-FKE42VV running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Dell/zynq-radar-sp/fpga/vivado/radar_vivado_rgb_build/radar_vivado.gen/sources_1/bd/radar_system/ip/radar_system_radar_axi_pulse_0_0/radar_system_radar_axi_pulse_0_0_sim_netlist.vhdl
-- Design      : radar_system_radar_axi_pulse_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity radar_system_radar_axi_pulse_0_0_radar_event_led is
  port (
    reply_queued_led : out STD_LOGIC;
    \awaddr_hold_reg[2]\ : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    clear : in STD_LOGIC;
    \phase_reg[0]_0\ : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 0 to 0 );
    aw_hold_valid : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of radar_system_radar_axi_pulse_0_0_radar_event_led : entity is "radar_event_led";
end radar_system_radar_axi_pulse_0_0_radar_event_led;

architecture STRUCTURE of radar_system_radar_axi_pulse_0_0_radar_event_led is
  signal \active_i_1__1_n_0\ : STD_LOGIC;
  signal active_reg_n_0 : STD_LOGIC;
  signal \^awaddr_hold_reg[2]\ : STD_LOGIC;
  signal \led_i_1__1_n_0\ : STD_LOGIC;
  signal \led_i_2__1_n_0\ : STD_LOGIC;
  signal \led_i_3__1_n_0\ : STD_LOGIC;
  signal \led_i_4__1_n_0\ : STD_LOGIC;
  signal \led_i_5__0_n_0\ : STD_LOGIC;
  signal \led_i_6__0_n_0\ : STD_LOGIC;
  signal \led_i_7__1_n_0\ : STD_LOGIC;
  signal \led_i_8__1_n_0\ : STD_LOGIC;
  signal \led_i_9__1_n_0\ : STD_LOGIC;
  signal phase : STD_LOGIC;
  signal \phase[0]_i_1_n_0\ : STD_LOGIC;
  signal \phase[1]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase[2]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase[3]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase[5]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase[5]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase[6]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase[7]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase[7]_i_4__1_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_4__1_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_5__1_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_6__1_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_4__1_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_5__1_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_4__1_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_5__1_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_4__1_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_5__1_n_0\ : STD_LOGIC;
  signal \phase_count[24]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase_count[24]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_4__1_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_5__1_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_2__1_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_3__1_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_4__1_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_5__1_n_0\ : STD_LOGIC;
  signal phase_count_reg : STD_LOGIC_VECTOR ( 25 downto 0 );
  signal \phase_count_reg[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1__1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1__1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1__1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__1_n_7\ : STD_LOGIC;
  signal \phase_reg_n_0_[0]\ : STD_LOGIC;
  signal \phase_reg_n_0_[1]\ : STD_LOGIC;
  signal \phase_reg_n_0_[2]\ : STD_LOGIC;
  signal \phase_reg_n_0_[3]\ : STD_LOGIC;
  signal \phase_reg_n_0_[4]\ : STD_LOGIC;
  signal \phase_reg_n_0_[5]\ : STD_LOGIC;
  signal \phase_reg_n_0_[6]\ : STD_LOGIC;
  signal \phase_reg_n_0_[7]\ : STD_LOGIC;
  signal \^reply_queued_led\ : STD_LOGIC;
  signal \NLW_phase_count_reg[24]_i_1__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_phase_count_reg[24]_i_1__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \led_i_4__1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \phase[1]_i_1__1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \phase[2]_i_1__1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \phase[3]_i_1__1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \phase[5]_i_1__1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \phase[5]_i_2__1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \phase[6]_i_1__1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \phase[7]_i_3__1\ : label is "soft_lutpair4";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \phase_count_reg[0]_i_1__1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[12]_i_1__1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[16]_i_1__1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[20]_i_1__1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[24]_i_1__1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[4]_i_1__1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[8]_i_1__1\ : label is 11;
begin
  \awaddr_hold_reg[2]\ <= \^awaddr_hold_reg[2]\;
  reply_queued_led <= \^reply_queued_led\;
\active_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7777F000"
    )
        port map (
      I0 => \led_i_3__1_n_0\,
      I1 => \led_i_2__1_n_0\,
      I2 => \phase_reg[0]_0\,
      I3 => \^awaddr_hold_reg[2]\,
      I4 => active_reg_n_0,
      O => \active_i_1__1_n_0\
    );
active_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \active_i_1__1_n_0\,
      Q => active_reg_n_0,
      R => clear
    );
\led_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FFC0C05500C0C0"
    )
        port map (
      I0 => \led_i_2__1_n_0\,
      I1 => \phase_reg[0]_0\,
      I2 => \^awaddr_hold_reg[2]\,
      I3 => \led_i_3__1_n_0\,
      I4 => active_reg_n_0,
      I5 => \^reply_queued_led\,
      O => \led_i_1__1_n_0\
    );
\led_i_2__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => \phase_reg_n_0_[4]\,
      I1 => \phase_reg_n_0_[5]\,
      I2 => \phase_reg_n_0_[6]\,
      I3 => \phase_reg_n_0_[7]\,
      I4 => \led_i_4__1_n_0\,
      O => \led_i_2__1_n_0\
    );
\led_i_3__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \led_i_5__0_n_0\,
      I1 => phase_count_reg(0),
      I2 => phase_count_reg(1),
      I3 => phase_count_reg(2),
      I4 => \led_i_6__0_n_0\,
      I5 => \led_i_7__1_n_0\,
      O => \led_i_3__1_n_0\
    );
led_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => Q(0),
      I1 => aw_hold_valid,
      I2 => s_axi_awaddr(0),
      O => \^awaddr_hold_reg[2]\
    );
\led_i_4__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => \phase_reg_n_0_[0]\,
      I1 => \phase_reg_n_0_[1]\,
      I2 => \phase_reg_n_0_[3]\,
      I3 => \phase_reg_n_0_[2]\,
      O => \led_i_4__1_n_0\
    );
\led_i_5__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => phase_count_reg(9),
      I1 => phase_count_reg(10),
      I2 => phase_count_reg(12),
      I3 => phase_count_reg(15),
      I4 => phase_count_reg(20),
      I5 => phase_count_reg(19),
      O => \led_i_5__0_n_0\
    );
\led_i_6__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => phase_count_reg(6),
      I1 => phase_count_reg(5),
      I2 => phase_count_reg(4),
      I3 => phase_count_reg(3),
      O => \led_i_6__0_n_0\
    );
\led_i_7__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \led_i_8__1_n_0\,
      I1 => phase_count_reg(11),
      I2 => phase_count_reg(8),
      I3 => phase_count_reg(7),
      I4 => \led_i_9__1_n_0\,
      O => \led_i_7__1_n_0\
    );
\led_i_8__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => phase_count_reg(17),
      I1 => phase_count_reg(16),
      I2 => phase_count_reg(14),
      I3 => phase_count_reg(13),
      O => \led_i_8__1_n_0\
    );
\led_i_9__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => phase_count_reg(18),
      I1 => phase_count_reg(21),
      I2 => phase_count_reg(23),
      I3 => phase_count_reg(22),
      I4 => phase_count_reg(25),
      I5 => phase_count_reg(24),
      O => \led_i_9__1_n_0\
    );
led_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \led_i_1__1_n_0\,
      Q => \^reply_queued_led\,
      R => clear
    );
\phase[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3333FFFF4444F000"
    )
        port map (
      I0 => \led_i_2__1_n_0\,
      I1 => \led_i_3__1_n_0\,
      I2 => \phase_reg[0]_0\,
      I3 => \^awaddr_hold_reg[2]\,
      I4 => active_reg_n_0,
      I5 => \phase_reg_n_0_[0]\,
      O => \phase[0]_i_1_n_0\
    );
\phase[1]_i_1__1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => \led_i_2__1_n_0\,
      I1 => \phase_reg_n_0_[0]\,
      I2 => \phase_reg_n_0_[1]\,
      O => \phase[1]_i_1__1_n_0\
    );
\phase[2]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1540"
    )
        port map (
      I0 => \led_i_2__1_n_0\,
      I1 => \phase_reg_n_0_[0]\,
      I2 => \phase_reg_n_0_[1]\,
      I3 => \phase_reg_n_0_[2]\,
      O => \phase[2]_i_1__1_n_0\
    );
\phase[3]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15554000"
    )
        port map (
      I0 => \led_i_2__1_n_0\,
      I1 => \phase_reg_n_0_[2]\,
      I2 => \phase_reg_n_0_[1]\,
      I3 => \phase_reg_n_0_[0]\,
      I4 => \phase_reg_n_0_[3]\,
      O => \phase[3]_i_1__1_n_0\
    );
\phase[4]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00007FFF00008000"
    )
        port map (
      I0 => \phase_reg_n_0_[2]\,
      I1 => \phase_reg_n_0_[1]\,
      I2 => \phase_reg_n_0_[0]\,
      I3 => \phase_reg_n_0_[3]\,
      I4 => \led_i_2__1_n_0\,
      I5 => \phase_reg_n_0_[4]\,
      O => \phase[4]_i_1__1_n_0\
    );
\phase[5]_i_1__1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"12"
    )
        port map (
      I0 => \phase[5]_i_2__1_n_0\,
      I1 => \led_i_2__1_n_0\,
      I2 => \phase_reg_n_0_[5]\,
      O => \phase[5]_i_1__1_n_0\
    );
\phase[5]_i_2__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \phase_reg_n_0_[4]\,
      I1 => \phase_reg_n_0_[3]\,
      I2 => \phase_reg_n_0_[0]\,
      I3 => \phase_reg_n_0_[1]\,
      I4 => \phase_reg_n_0_[2]\,
      O => \phase[5]_i_2__1_n_0\
    );
\phase[6]_i_1__1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"21"
    )
        port map (
      I0 => \phase[7]_i_4__1_n_0\,
      I1 => \led_i_2__1_n_0\,
      I2 => \phase_reg_n_0_[6]\,
      O => \phase[6]_i_1__1_n_0\
    );
\phase[7]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000A808FFFFFFFF"
    )
        port map (
      I0 => \phase_reg[0]_0\,
      I1 => s_axi_awaddr(0),
      I2 => aw_hold_valid,
      I3 => Q(0),
      I4 => active_reg_n_0,
      I5 => s_axi_aresetn,
      O => \phase[7]_i_1__0_n_0\
    );
\phase[7]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => active_reg_n_0,
      I1 => \led_i_3__1_n_0\,
      O => phase
    );
\phase[7]_i_3__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0B04"
    )
        port map (
      I0 => \phase[7]_i_4__1_n_0\,
      I1 => \phase_reg_n_0_[6]\,
      I2 => \led_i_2__1_n_0\,
      I3 => \phase_reg_n_0_[7]\,
      O => \phase[7]_i_3__1_n_0\
    );
\phase[7]_i_4__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \phase_reg_n_0_[2]\,
      I1 => \phase_reg_n_0_[1]\,
      I2 => \phase_reg_n_0_[0]\,
      I3 => \phase_reg_n_0_[3]\,
      I4 => \phase_reg_n_0_[4]\,
      I5 => \phase_reg_n_0_[5]\,
      O => \phase[7]_i_4__1_n_0\
    );
\phase_count[0]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(0),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[0]_i_2__1_n_0\
    );
\phase_count[0]_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(3),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[0]_i_3__1_n_0\
    );
\phase_count[0]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(2),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[0]_i_4__1_n_0\
    );
\phase_count[0]_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(1),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[0]_i_5__1_n_0\
    );
\phase_count[0]_i_6__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase_count_reg(0),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[0]_i_6__1_n_0\
    );
\phase_count[12]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(15),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[12]_i_2__1_n_0\
    );
\phase_count[12]_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(14),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[12]_i_3__1_n_0\
    );
\phase_count[12]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(13),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[12]_i_4__1_n_0\
    );
\phase_count[12]_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(12),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[12]_i_5__1_n_0\
    );
\phase_count[16]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(19),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[16]_i_2__1_n_0\
    );
\phase_count[16]_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(18),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[16]_i_3__1_n_0\
    );
\phase_count[16]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(17),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[16]_i_4__1_n_0\
    );
\phase_count[16]_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(16),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[16]_i_5__1_n_0\
    );
\phase_count[20]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(23),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[20]_i_2__1_n_0\
    );
\phase_count[20]_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(22),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[20]_i_3__1_n_0\
    );
\phase_count[20]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(21),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[20]_i_4__1_n_0\
    );
\phase_count[20]_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(20),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[20]_i_5__1_n_0\
    );
\phase_count[24]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(25),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[24]_i_2__1_n_0\
    );
\phase_count[24]_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(24),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[24]_i_3__1_n_0\
    );
\phase_count[4]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(7),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[4]_i_2__1_n_0\
    );
\phase_count[4]_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(6),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[4]_i_3__1_n_0\
    );
\phase_count[4]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(5),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[4]_i_4__1_n_0\
    );
\phase_count[4]_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(4),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[4]_i_5__1_n_0\
    );
\phase_count[8]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(11),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[8]_i_2__1_n_0\
    );
\phase_count[8]_i_3__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(10),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[8]_i_3__1_n_0\
    );
\phase_count[8]_i_4__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(9),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[8]_i_4__1_n_0\
    );
\phase_count[8]_i_5__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(8),
      I1 => \led_i_3__1_n_0\,
      O => \phase_count[8]_i_5__1_n_0\
    );
\phase_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__1_n_7\,
      Q => phase_count_reg(0),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[0]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \phase_count_reg[0]_i_1__1_n_0\,
      CO(2) => \phase_count_reg[0]_i_1__1_n_1\,
      CO(1) => \phase_count_reg[0]_i_1__1_n_2\,
      CO(0) => \phase_count_reg[0]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \phase_count[0]_i_2__1_n_0\,
      O(3) => \phase_count_reg[0]_i_1__1_n_4\,
      O(2) => \phase_count_reg[0]_i_1__1_n_5\,
      O(1) => \phase_count_reg[0]_i_1__1_n_6\,
      O(0) => \phase_count_reg[0]_i_1__1_n_7\,
      S(3) => \phase_count[0]_i_3__1_n_0\,
      S(2) => \phase_count[0]_i_4__1_n_0\,
      S(1) => \phase_count[0]_i_5__1_n_0\,
      S(0) => \phase_count[0]_i_6__1_n_0\
    );
\phase_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__1_n_5\,
      Q => phase_count_reg(10),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__1_n_4\,
      Q => phase_count_reg(11),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__1_n_7\,
      Q => phase_count_reg(12),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[12]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[8]_i_1__1_n_0\,
      CO(3) => \phase_count_reg[12]_i_1__1_n_0\,
      CO(2) => \phase_count_reg[12]_i_1__1_n_1\,
      CO(1) => \phase_count_reg[12]_i_1__1_n_2\,
      CO(0) => \phase_count_reg[12]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[12]_i_1__1_n_4\,
      O(2) => \phase_count_reg[12]_i_1__1_n_5\,
      O(1) => \phase_count_reg[12]_i_1__1_n_6\,
      O(0) => \phase_count_reg[12]_i_1__1_n_7\,
      S(3) => \phase_count[12]_i_2__1_n_0\,
      S(2) => \phase_count[12]_i_3__1_n_0\,
      S(1) => \phase_count[12]_i_4__1_n_0\,
      S(0) => \phase_count[12]_i_5__1_n_0\
    );
\phase_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__1_n_6\,
      Q => phase_count_reg(13),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__1_n_5\,
      Q => phase_count_reg(14),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__1_n_4\,
      Q => phase_count_reg(15),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__1_n_7\,
      Q => phase_count_reg(16),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[16]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[12]_i_1__1_n_0\,
      CO(3) => \phase_count_reg[16]_i_1__1_n_0\,
      CO(2) => \phase_count_reg[16]_i_1__1_n_1\,
      CO(1) => \phase_count_reg[16]_i_1__1_n_2\,
      CO(0) => \phase_count_reg[16]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[16]_i_1__1_n_4\,
      O(2) => \phase_count_reg[16]_i_1__1_n_5\,
      O(1) => \phase_count_reg[16]_i_1__1_n_6\,
      O(0) => \phase_count_reg[16]_i_1__1_n_7\,
      S(3) => \phase_count[16]_i_2__1_n_0\,
      S(2) => \phase_count[16]_i_3__1_n_0\,
      S(1) => \phase_count[16]_i_4__1_n_0\,
      S(0) => \phase_count[16]_i_5__1_n_0\
    );
\phase_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__1_n_6\,
      Q => phase_count_reg(17),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__1_n_5\,
      Q => phase_count_reg(18),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__1_n_4\,
      Q => phase_count_reg(19),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__1_n_6\,
      Q => phase_count_reg(1),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__1_n_7\,
      Q => phase_count_reg(20),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[20]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[16]_i_1__1_n_0\,
      CO(3) => \phase_count_reg[20]_i_1__1_n_0\,
      CO(2) => \phase_count_reg[20]_i_1__1_n_1\,
      CO(1) => \phase_count_reg[20]_i_1__1_n_2\,
      CO(0) => \phase_count_reg[20]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[20]_i_1__1_n_4\,
      O(2) => \phase_count_reg[20]_i_1__1_n_5\,
      O(1) => \phase_count_reg[20]_i_1__1_n_6\,
      O(0) => \phase_count_reg[20]_i_1__1_n_7\,
      S(3) => \phase_count[20]_i_2__1_n_0\,
      S(2) => \phase_count[20]_i_3__1_n_0\,
      S(1) => \phase_count[20]_i_4__1_n_0\,
      S(0) => \phase_count[20]_i_5__1_n_0\
    );
\phase_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__1_n_6\,
      Q => phase_count_reg(21),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__1_n_5\,
      Q => phase_count_reg(22),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__1_n_4\,
      Q => phase_count_reg(23),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[24]_i_1__1_n_7\,
      Q => phase_count_reg(24),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[24]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[20]_i_1__1_n_0\,
      CO(3 downto 1) => \NLW_phase_count_reg[24]_i_1__1_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \phase_count_reg[24]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_phase_count_reg[24]_i_1__1_O_UNCONNECTED\(3 downto 2),
      O(1) => \phase_count_reg[24]_i_1__1_n_6\,
      O(0) => \phase_count_reg[24]_i_1__1_n_7\,
      S(3 downto 2) => B"00",
      S(1) => \phase_count[24]_i_2__1_n_0\,
      S(0) => \phase_count[24]_i_3__1_n_0\
    );
\phase_count_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[24]_i_1__1_n_6\,
      Q => phase_count_reg(25),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__1_n_5\,
      Q => phase_count_reg(2),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__1_n_4\,
      Q => phase_count_reg(3),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__1_n_7\,
      Q => phase_count_reg(4),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[4]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[0]_i_1__1_n_0\,
      CO(3) => \phase_count_reg[4]_i_1__1_n_0\,
      CO(2) => \phase_count_reg[4]_i_1__1_n_1\,
      CO(1) => \phase_count_reg[4]_i_1__1_n_2\,
      CO(0) => \phase_count_reg[4]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[4]_i_1__1_n_4\,
      O(2) => \phase_count_reg[4]_i_1__1_n_5\,
      O(1) => \phase_count_reg[4]_i_1__1_n_6\,
      O(0) => \phase_count_reg[4]_i_1__1_n_7\,
      S(3) => \phase_count[4]_i_2__1_n_0\,
      S(2) => \phase_count[4]_i_3__1_n_0\,
      S(1) => \phase_count[4]_i_4__1_n_0\,
      S(0) => \phase_count[4]_i_5__1_n_0\
    );
\phase_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__1_n_6\,
      Q => phase_count_reg(5),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__1_n_5\,
      Q => phase_count_reg(6),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__1_n_4\,
      Q => phase_count_reg(7),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__1_n_7\,
      Q => phase_count_reg(8),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_count_reg[8]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[4]_i_1__1_n_0\,
      CO(3) => \phase_count_reg[8]_i_1__1_n_0\,
      CO(2) => \phase_count_reg[8]_i_1__1_n_1\,
      CO(1) => \phase_count_reg[8]_i_1__1_n_2\,
      CO(0) => \phase_count_reg[8]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[8]_i_1__1_n_4\,
      O(2) => \phase_count_reg[8]_i_1__1_n_5\,
      O(1) => \phase_count_reg[8]_i_1__1_n_6\,
      O(0) => \phase_count_reg[8]_i_1__1_n_7\,
      S(3) => \phase_count[8]_i_2__1_n_0\,
      S(2) => \phase_count[8]_i_3__1_n_0\,
      S(1) => \phase_count[8]_i_4__1_n_0\,
      S(0) => \phase_count[8]_i_5__1_n_0\
    );
\phase_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__1_n_6\,
      Q => phase_count_reg(9),
      R => \phase[7]_i_1__0_n_0\
    );
\phase_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \phase[0]_i_1_n_0\,
      Q => \phase_reg_n_0_[0]\,
      R => clear
    );
\phase_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[1]_i_1__1_n_0\,
      Q => \phase_reg_n_0_[1]\,
      R => \phase[7]_i_1__0_n_0\
    );
\phase_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[2]_i_1__1_n_0\,
      Q => \phase_reg_n_0_[2]\,
      R => \phase[7]_i_1__0_n_0\
    );
\phase_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[3]_i_1__1_n_0\,
      Q => \phase_reg_n_0_[3]\,
      R => \phase[7]_i_1__0_n_0\
    );
\phase_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[4]_i_1__1_n_0\,
      Q => \phase_reg_n_0_[4]\,
      R => \phase[7]_i_1__0_n_0\
    );
\phase_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[5]_i_1__1_n_0\,
      Q => \phase_reg_n_0_[5]\,
      R => \phase[7]_i_1__0_n_0\
    );
\phase_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[6]_i_1__1_n_0\,
      Q => \phase_reg_n_0_[6]\,
      R => \phase[7]_i_1__0_n_0\
    );
\phase_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[7]_i_3__1_n_0\,
      Q => \phase_reg_n_0_[7]\,
      R => \phase[7]_i_1__0_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity radar_system_radar_axi_pulse_0_0_radar_event_led_0 is
  port (
    result_led : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    clear : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 0 to 0 );
    \phase_reg[3]_0\ : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 0 to 0 );
    \phase_reg[3]_1\ : in STD_LOGIC;
    led_i_3_0 : in STD_LOGIC;
    led_i_3_1 : in STD_LOGIC;
    led_i_3_2 : in STD_LOGIC_VECTOR ( 0 to 0 );
    aw_hold_valid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 0 to 0 );
    led_i_3_3 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of radar_system_radar_axi_pulse_0_0_radar_event_led_0 : entity is "radar_event_led";
end radar_system_radar_axi_pulse_0_0_radar_event_led_0;

architecture STRUCTURE of radar_system_radar_axi_pulse_0_0_radar_event_led_0 is
  signal active : STD_LOGIC;
  signal \active_i_1__0_n_0\ : STD_LOGIC;
  signal active_reg_n_0 : STD_LOGIC;
  signal \led_i_10__0_n_0\ : STD_LOGIC;
  signal \led_i_11__0_n_0\ : STD_LOGIC;
  signal \led_i_1__0_n_0\ : STD_LOGIC;
  signal \led_i_2__0_n_0\ : STD_LOGIC;
  signal \led_i_4__0_n_0\ : STD_LOGIC;
  signal \led_i_5__1_n_0\ : STD_LOGIC;
  signal led_i_6_n_0 : STD_LOGIC;
  signal \led_i_7__0_n_0\ : STD_LOGIC;
  signal \led_i_8__0_n_0\ : STD_LOGIC;
  signal \led_i_9__0_n_0\ : STD_LOGIC;
  signal phase : STD_LOGIC;
  signal \phase[0]_i_1_n_0\ : STD_LOGIC;
  signal \phase[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase[5]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase[7]_i_1_n_0\ : STD_LOGIC;
  signal \phase[7]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase[7]_i_4__0_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_4__0_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_5__0_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_6__0_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_4__0_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_5__0_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_4__0_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_5__0_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_4__0_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_5__0_n_0\ : STD_LOGIC;
  signal \phase_count[24]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase_count[24]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_4__0_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_5__0_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_2__0_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_3__0_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_4__0_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_5__0_n_0\ : STD_LOGIC;
  signal phase_count_reg : STD_LOGIC_VECTOR ( 25 downto 0 );
  signal \phase_count_reg[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__0_n_1\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__0_n_2\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__0_n_3\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__0_n_4\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__0_n_5\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__0_n_6\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1__0_n_7\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_1\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_2\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_3\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_4\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_5\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_6\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1__0_n_7\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_1\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_2\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_3\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_4\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_5\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_6\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1__0_n_7\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_1\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_2\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_3\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_4\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_5\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_6\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1__0_n_7\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1__0_n_3\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1__0_n_6\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1__0_n_7\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_1\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_2\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_3\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_4\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_5\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_6\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1__0_n_7\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_1\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_2\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_3\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_4\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_5\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_6\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1__0_n_7\ : STD_LOGIC;
  signal \phase_reg_n_0_[0]\ : STD_LOGIC;
  signal \phase_reg_n_0_[1]\ : STD_LOGIC;
  signal \phase_reg_n_0_[2]\ : STD_LOGIC;
  signal \phase_reg_n_0_[3]\ : STD_LOGIC;
  signal \phase_reg_n_0_[4]\ : STD_LOGIC;
  signal \phase_reg_n_0_[5]\ : STD_LOGIC;
  signal \phase_reg_n_0_[6]\ : STD_LOGIC;
  signal \phase_reg_n_0_[7]\ : STD_LOGIC;
  signal \^result_led\ : STD_LOGIC;
  signal \NLW_phase_count_reg[24]_i_1__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_phase_count_reg[24]_i_1__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \active_i_1__0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \led_i_1__0\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \led_i_5__1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \phase[1]_i_1__0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \phase[2]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \phase[3]_i_1__0\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \phase[5]_i_1__0\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \phase[5]_i_2__0\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \phase[6]_i_1__0\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \phase[7]_i_3__0\ : label is "soft_lutpair9";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \phase_count_reg[0]_i_1__0\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[12]_i_1__0\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[16]_i_1__0\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[20]_i_1__0\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[24]_i_1__0\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[4]_i_1__0\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[8]_i_1__0\ : label is 11;
begin
  result_led <= \^result_led\;
\active_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF70"
    )
        port map (
      I0 => \led_i_4__0_n_0\,
      I1 => \led_i_2__0_n_0\,
      I2 => active_reg_n_0,
      I3 => active,
      O => \active_i_1__0_n_0\
    );
active_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \active_i_1__0_n_0\,
      Q => active_reg_n_0,
      R => clear
    );
\led_i_10__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => phase_count_reg(17),
      I1 => phase_count_reg(16),
      I2 => phase_count_reg(14),
      I3 => phase_count_reg(13),
      O => \led_i_10__0_n_0\
    );
\led_i_11__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => phase_count_reg(18),
      I1 => phase_count_reg(21),
      I2 => phase_count_reg(23),
      I3 => phase_count_reg(22),
      I4 => phase_count_reg(25),
      I5 => phase_count_reg(24),
      O => \led_i_11__0_n_0\
    );
\led_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CFCCD0CC"
    )
        port map (
      I0 => \led_i_2__0_n_0\,
      I1 => active,
      I2 => \led_i_4__0_n_0\,
      I3 => active_reg_n_0,
      I4 => \^result_led\,
      O => \led_i_1__0_n_0\
    );
\led_i_2__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => \phase_reg_n_0_[4]\,
      I1 => \phase_reg_n_0_[5]\,
      I2 => \phase_reg_n_0_[6]\,
      I3 => \phase_reg_n_0_[7]\,
      I4 => \led_i_5__1_n_0\,
      O => \led_i_2__0_n_0\
    );
led_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4044400000000000"
    )
        port map (
      I0 => active_reg_n_0,
      I1 => led_i_6_n_0,
      I2 => Q(0),
      I3 => \phase_reg[3]_0\,
      I4 => s_axi_wdata(0),
      I5 => \phase_reg[3]_1\,
      O => active
    );
\led_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \led_i_7__0_n_0\,
      I1 => phase_count_reg(0),
      I2 => phase_count_reg(1),
      I3 => phase_count_reg(2),
      I4 => \led_i_8__0_n_0\,
      I5 => \led_i_9__0_n_0\,
      O => \led_i_4__0_n_0\
    );
\led_i_5__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => \phase_reg_n_0_[0]\,
      I1 => \phase_reg_n_0_[1]\,
      I2 => \phase_reg_n_0_[3]\,
      I3 => \phase_reg_n_0_[2]\,
      O => \led_i_5__1_n_0\
    );
led_i_6: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0400044400000000"
    )
        port map (
      I0 => led_i_3_0,
      I1 => led_i_3_1,
      I2 => led_i_3_2(0),
      I3 => aw_hold_valid,
      I4 => s_axi_awaddr(0),
      I5 => led_i_3_3,
      O => led_i_6_n_0
    );
\led_i_7__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => phase_count_reg(9),
      I1 => phase_count_reg(10),
      I2 => phase_count_reg(12),
      I3 => phase_count_reg(15),
      I4 => phase_count_reg(20),
      I5 => phase_count_reg(19),
      O => \led_i_7__0_n_0\
    );
\led_i_8__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => phase_count_reg(6),
      I1 => phase_count_reg(5),
      I2 => phase_count_reg(4),
      I3 => phase_count_reg(3),
      O => \led_i_8__0_n_0\
    );
\led_i_9__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \led_i_10__0_n_0\,
      I1 => phase_count_reg(11),
      I2 => phase_count_reg(8),
      I3 => phase_count_reg(7),
      I4 => \led_i_11__0_n_0\,
      O => \led_i_9__0_n_0\
    );
led_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \led_i_1__0_n_0\,
      Q => \^result_led\,
      R => clear
    );
\phase[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF3FFF40"
    )
        port map (
      I0 => \led_i_2__0_n_0\,
      I1 => \led_i_4__0_n_0\,
      I2 => active_reg_n_0,
      I3 => active,
      I4 => \phase_reg_n_0_[0]\,
      O => \phase[0]_i_1_n_0\
    );
\phase[1]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => \led_i_2__0_n_0\,
      I1 => \phase_reg_n_0_[0]\,
      I2 => \phase_reg_n_0_[1]\,
      O => \phase[1]_i_1__0_n_0\
    );
\phase[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1540"
    )
        port map (
      I0 => \led_i_2__0_n_0\,
      I1 => \phase_reg_n_0_[0]\,
      I2 => \phase_reg_n_0_[1]\,
      I3 => \phase_reg_n_0_[2]\,
      O => \phase[2]_i_1__0_n_0\
    );
\phase[3]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15554000"
    )
        port map (
      I0 => \led_i_2__0_n_0\,
      I1 => \phase_reg_n_0_[2]\,
      I2 => \phase_reg_n_0_[1]\,
      I3 => \phase_reg_n_0_[0]\,
      I4 => \phase_reg_n_0_[3]\,
      O => \phase[3]_i_1__0_n_0\
    );
\phase[4]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00007FFF00008000"
    )
        port map (
      I0 => \phase_reg_n_0_[2]\,
      I1 => \phase_reg_n_0_[1]\,
      I2 => \phase_reg_n_0_[0]\,
      I3 => \phase_reg_n_0_[3]\,
      I4 => \led_i_2__0_n_0\,
      I5 => \phase_reg_n_0_[4]\,
      O => \phase[4]_i_1__0_n_0\
    );
\phase[5]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"12"
    )
        port map (
      I0 => \phase[5]_i_2__0_n_0\,
      I1 => \led_i_2__0_n_0\,
      I2 => \phase_reg_n_0_[5]\,
      O => \phase[5]_i_1__0_n_0\
    );
\phase[5]_i_2__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \phase_reg_n_0_[4]\,
      I1 => \phase_reg_n_0_[3]\,
      I2 => \phase_reg_n_0_[0]\,
      I3 => \phase_reg_n_0_[1]\,
      I4 => \phase_reg_n_0_[2]\,
      O => \phase[5]_i_2__0_n_0\
    );
\phase[6]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"21"
    )
        port map (
      I0 => \phase[7]_i_4__0_n_0\,
      I1 => \led_i_2__0_n_0\,
      I2 => \phase_reg_n_0_[6]\,
      O => \phase[6]_i_1__0_n_0\
    );
\phase[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => active,
      I1 => s_axi_aresetn,
      O => \phase[7]_i_1_n_0\
    );
\phase[7]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => active_reg_n_0,
      I1 => \led_i_4__0_n_0\,
      O => phase
    );
\phase[7]_i_3__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0B04"
    )
        port map (
      I0 => \phase[7]_i_4__0_n_0\,
      I1 => \phase_reg_n_0_[6]\,
      I2 => \led_i_2__0_n_0\,
      I3 => \phase_reg_n_0_[7]\,
      O => \phase[7]_i_3__0_n_0\
    );
\phase[7]_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \phase_reg_n_0_[2]\,
      I1 => \phase_reg_n_0_[1]\,
      I2 => \phase_reg_n_0_[0]\,
      I3 => \phase_reg_n_0_[3]\,
      I4 => \phase_reg_n_0_[4]\,
      I5 => \phase_reg_n_0_[5]\,
      O => \phase[7]_i_4__0_n_0\
    );
\phase_count[0]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(0),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[0]_i_2__0_n_0\
    );
\phase_count[0]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(3),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[0]_i_3__0_n_0\
    );
\phase_count[0]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(2),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[0]_i_4__0_n_0\
    );
\phase_count[0]_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(1),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[0]_i_5__0_n_0\
    );
\phase_count[0]_i_6__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase_count_reg(0),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[0]_i_6__0_n_0\
    );
\phase_count[12]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(15),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[12]_i_2__0_n_0\
    );
\phase_count[12]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(14),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[12]_i_3__0_n_0\
    );
\phase_count[12]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(13),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[12]_i_4__0_n_0\
    );
\phase_count[12]_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(12),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[12]_i_5__0_n_0\
    );
\phase_count[16]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(19),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[16]_i_2__0_n_0\
    );
\phase_count[16]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(18),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[16]_i_3__0_n_0\
    );
\phase_count[16]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(17),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[16]_i_4__0_n_0\
    );
\phase_count[16]_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(16),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[16]_i_5__0_n_0\
    );
\phase_count[20]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(23),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[20]_i_2__0_n_0\
    );
\phase_count[20]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(22),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[20]_i_3__0_n_0\
    );
\phase_count[20]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(21),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[20]_i_4__0_n_0\
    );
\phase_count[20]_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(20),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[20]_i_5__0_n_0\
    );
\phase_count[24]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(25),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[24]_i_2__0_n_0\
    );
\phase_count[24]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(24),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[24]_i_3__0_n_0\
    );
\phase_count[4]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(7),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[4]_i_2__0_n_0\
    );
\phase_count[4]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(6),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[4]_i_3__0_n_0\
    );
\phase_count[4]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(5),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[4]_i_4__0_n_0\
    );
\phase_count[4]_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(4),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[4]_i_5__0_n_0\
    );
\phase_count[8]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(11),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[8]_i_2__0_n_0\
    );
\phase_count[8]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(10),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[8]_i_3__0_n_0\
    );
\phase_count[8]_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(9),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[8]_i_4__0_n_0\
    );
\phase_count[8]_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(8),
      I1 => \led_i_4__0_n_0\,
      O => \phase_count[8]_i_5__0_n_0\
    );
\phase_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__0_n_7\,
      Q => phase_count_reg(0),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[0]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \phase_count_reg[0]_i_1__0_n_0\,
      CO(2) => \phase_count_reg[0]_i_1__0_n_1\,
      CO(1) => \phase_count_reg[0]_i_1__0_n_2\,
      CO(0) => \phase_count_reg[0]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \phase_count[0]_i_2__0_n_0\,
      O(3) => \phase_count_reg[0]_i_1__0_n_4\,
      O(2) => \phase_count_reg[0]_i_1__0_n_5\,
      O(1) => \phase_count_reg[0]_i_1__0_n_6\,
      O(0) => \phase_count_reg[0]_i_1__0_n_7\,
      S(3) => \phase_count[0]_i_3__0_n_0\,
      S(2) => \phase_count[0]_i_4__0_n_0\,
      S(1) => \phase_count[0]_i_5__0_n_0\,
      S(0) => \phase_count[0]_i_6__0_n_0\
    );
\phase_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__0_n_5\,
      Q => phase_count_reg(10),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__0_n_4\,
      Q => phase_count_reg(11),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__0_n_7\,
      Q => phase_count_reg(12),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[12]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[8]_i_1__0_n_0\,
      CO(3) => \phase_count_reg[12]_i_1__0_n_0\,
      CO(2) => \phase_count_reg[12]_i_1__0_n_1\,
      CO(1) => \phase_count_reg[12]_i_1__0_n_2\,
      CO(0) => \phase_count_reg[12]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[12]_i_1__0_n_4\,
      O(2) => \phase_count_reg[12]_i_1__0_n_5\,
      O(1) => \phase_count_reg[12]_i_1__0_n_6\,
      O(0) => \phase_count_reg[12]_i_1__0_n_7\,
      S(3) => \phase_count[12]_i_2__0_n_0\,
      S(2) => \phase_count[12]_i_3__0_n_0\,
      S(1) => \phase_count[12]_i_4__0_n_0\,
      S(0) => \phase_count[12]_i_5__0_n_0\
    );
\phase_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__0_n_6\,
      Q => phase_count_reg(13),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__0_n_5\,
      Q => phase_count_reg(14),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1__0_n_4\,
      Q => phase_count_reg(15),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__0_n_7\,
      Q => phase_count_reg(16),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[16]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[12]_i_1__0_n_0\,
      CO(3) => \phase_count_reg[16]_i_1__0_n_0\,
      CO(2) => \phase_count_reg[16]_i_1__0_n_1\,
      CO(1) => \phase_count_reg[16]_i_1__0_n_2\,
      CO(0) => \phase_count_reg[16]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[16]_i_1__0_n_4\,
      O(2) => \phase_count_reg[16]_i_1__0_n_5\,
      O(1) => \phase_count_reg[16]_i_1__0_n_6\,
      O(0) => \phase_count_reg[16]_i_1__0_n_7\,
      S(3) => \phase_count[16]_i_2__0_n_0\,
      S(2) => \phase_count[16]_i_3__0_n_0\,
      S(1) => \phase_count[16]_i_4__0_n_0\,
      S(0) => \phase_count[16]_i_5__0_n_0\
    );
\phase_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__0_n_6\,
      Q => phase_count_reg(17),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__0_n_5\,
      Q => phase_count_reg(18),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1__0_n_4\,
      Q => phase_count_reg(19),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__0_n_6\,
      Q => phase_count_reg(1),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__0_n_7\,
      Q => phase_count_reg(20),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[20]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[16]_i_1__0_n_0\,
      CO(3) => \phase_count_reg[20]_i_1__0_n_0\,
      CO(2) => \phase_count_reg[20]_i_1__0_n_1\,
      CO(1) => \phase_count_reg[20]_i_1__0_n_2\,
      CO(0) => \phase_count_reg[20]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[20]_i_1__0_n_4\,
      O(2) => \phase_count_reg[20]_i_1__0_n_5\,
      O(1) => \phase_count_reg[20]_i_1__0_n_6\,
      O(0) => \phase_count_reg[20]_i_1__0_n_7\,
      S(3) => \phase_count[20]_i_2__0_n_0\,
      S(2) => \phase_count[20]_i_3__0_n_0\,
      S(1) => \phase_count[20]_i_4__0_n_0\,
      S(0) => \phase_count[20]_i_5__0_n_0\
    );
\phase_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__0_n_6\,
      Q => phase_count_reg(21),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__0_n_5\,
      Q => phase_count_reg(22),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1__0_n_4\,
      Q => phase_count_reg(23),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[24]_i_1__0_n_7\,
      Q => phase_count_reg(24),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[24]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[20]_i_1__0_n_0\,
      CO(3 downto 1) => \NLW_phase_count_reg[24]_i_1__0_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \phase_count_reg[24]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_phase_count_reg[24]_i_1__0_O_UNCONNECTED\(3 downto 2),
      O(1) => \phase_count_reg[24]_i_1__0_n_6\,
      O(0) => \phase_count_reg[24]_i_1__0_n_7\,
      S(3 downto 2) => B"00",
      S(1) => \phase_count[24]_i_2__0_n_0\,
      S(0) => \phase_count[24]_i_3__0_n_0\
    );
\phase_count_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[24]_i_1__0_n_6\,
      Q => phase_count_reg(25),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__0_n_5\,
      Q => phase_count_reg(2),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1__0_n_4\,
      Q => phase_count_reg(3),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__0_n_7\,
      Q => phase_count_reg(4),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[4]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[0]_i_1__0_n_0\,
      CO(3) => \phase_count_reg[4]_i_1__0_n_0\,
      CO(2) => \phase_count_reg[4]_i_1__0_n_1\,
      CO(1) => \phase_count_reg[4]_i_1__0_n_2\,
      CO(0) => \phase_count_reg[4]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[4]_i_1__0_n_4\,
      O(2) => \phase_count_reg[4]_i_1__0_n_5\,
      O(1) => \phase_count_reg[4]_i_1__0_n_6\,
      O(0) => \phase_count_reg[4]_i_1__0_n_7\,
      S(3) => \phase_count[4]_i_2__0_n_0\,
      S(2) => \phase_count[4]_i_3__0_n_0\,
      S(1) => \phase_count[4]_i_4__0_n_0\,
      S(0) => \phase_count[4]_i_5__0_n_0\
    );
\phase_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__0_n_6\,
      Q => phase_count_reg(5),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__0_n_5\,
      Q => phase_count_reg(6),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1__0_n_4\,
      Q => phase_count_reg(7),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__0_n_7\,
      Q => phase_count_reg(8),
      R => \phase[7]_i_1_n_0\
    );
\phase_count_reg[8]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[4]_i_1__0_n_0\,
      CO(3) => \phase_count_reg[8]_i_1__0_n_0\,
      CO(2) => \phase_count_reg[8]_i_1__0_n_1\,
      CO(1) => \phase_count_reg[8]_i_1__0_n_2\,
      CO(0) => \phase_count_reg[8]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[8]_i_1__0_n_4\,
      O(2) => \phase_count_reg[8]_i_1__0_n_5\,
      O(1) => \phase_count_reg[8]_i_1__0_n_6\,
      O(0) => \phase_count_reg[8]_i_1__0_n_7\,
      S(3) => \phase_count[8]_i_2__0_n_0\,
      S(2) => \phase_count[8]_i_3__0_n_0\,
      S(1) => \phase_count[8]_i_4__0_n_0\,
      S(0) => \phase_count[8]_i_5__0_n_0\
    );
\phase_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1__0_n_6\,
      Q => phase_count_reg(9),
      R => \phase[7]_i_1_n_0\
    );
\phase_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \phase[0]_i_1_n_0\,
      Q => \phase_reg_n_0_[0]\,
      R => clear
    );
\phase_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[1]_i_1__0_n_0\,
      Q => \phase_reg_n_0_[1]\,
      R => \phase[7]_i_1_n_0\
    );
\phase_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[2]_i_1__0_n_0\,
      Q => \phase_reg_n_0_[2]\,
      R => \phase[7]_i_1_n_0\
    );
\phase_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[3]_i_1__0_n_0\,
      Q => \phase_reg_n_0_[3]\,
      R => \phase[7]_i_1_n_0\
    );
\phase_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[4]_i_1__0_n_0\,
      Q => \phase_reg_n_0_[4]\,
      R => \phase[7]_i_1_n_0\
    );
\phase_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[5]_i_1__0_n_0\,
      Q => \phase_reg_n_0_[5]\,
      R => \phase[7]_i_1_n_0\
    );
\phase_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[6]_i_1__0_n_0\,
      Q => \phase_reg_n_0_[6]\,
      R => \phase[7]_i_1_n_0\
    );
\phase_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase,
      D => \phase[7]_i_3__0_n_0\,
      Q => \phase_reg_n_0_[7]\,
      R => \phase[7]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity radar_system_radar_axi_pulse_0_0_radar_event_led_1 is
  port (
    rx_packet_led : out STD_LOGIC;
    \wdata_hold_reg[0]\ : out STD_LOGIC;
    s_axi_wstrb_0_sp_1 : out STD_LOGIC;
    s_axi_awaddr_4_sp_1 : out STD_LOGIC;
    s_axi_awaddr_1_sp_1 : out STD_LOGIC;
    p_6_in : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    clear : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    aw_hold_valid : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_aresetn : in STD_LOGIC;
    \phase_reg[0]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \phase_reg[0]_1\ : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 0 to 0 );
    led_i_3 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \pw_ticks_reg_reg[0]\ : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_awvalid : in STD_LOGIC;
    \phase_reg[0]_2\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of radar_system_radar_axi_pulse_0_0_radar_event_led_1 : entity is "radar_event_led";
end radar_system_radar_axi_pulse_0_0_radar_event_led_1;

architecture STRUCTURE of radar_system_radar_axi_pulse_0_0_radar_event_led_1 is
  signal active_i_1_n_0 : STD_LOGIC;
  signal active_reg_n_0 : STD_LOGIC;
  signal led_i_10_n_0 : STD_LOGIC;
  signal led_i_11_n_0 : STD_LOGIC;
  signal led_i_12_n_0 : STD_LOGIC;
  signal led_i_13_n_0 : STD_LOGIC;
  signal led_i_1_n_0 : STD_LOGIC;
  signal led_i_2_n_0 : STD_LOGIC;
  signal led_i_5_n_0 : STD_LOGIC;
  signal \led_i_6__1_n_0\ : STD_LOGIC;
  signal led_i_8_n_0 : STD_LOGIC;
  signal led_i_9_n_0 : STD_LOGIC;
  signal p_2_in : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \^p_6_in\ : STD_LOGIC;
  signal phase : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \phase[0]_i_1_n_0\ : STD_LOGIC;
  signal \phase[5]_i_2_n_0\ : STD_LOGIC;
  signal \phase[7]_i_1__1_n_0\ : STD_LOGIC;
  signal \phase[7]_i_4_n_0\ : STD_LOGIC;
  signal phase_0 : STD_LOGIC;
  signal \phase_count[0]_i_2_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_3_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_4_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_5_n_0\ : STD_LOGIC;
  signal \phase_count[0]_i_6_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_2_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_3_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_4_n_0\ : STD_LOGIC;
  signal \phase_count[12]_i_5_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_2_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_3_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_4_n_0\ : STD_LOGIC;
  signal \phase_count[16]_i_5_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_2_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_3_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_4_n_0\ : STD_LOGIC;
  signal \phase_count[20]_i_5_n_0\ : STD_LOGIC;
  signal \phase_count[24]_i_2_n_0\ : STD_LOGIC;
  signal \phase_count[24]_i_3_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_2_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_3_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_4_n_0\ : STD_LOGIC;
  signal \phase_count[4]_i_5_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_2_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_3_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_4_n_0\ : STD_LOGIC;
  signal \phase_count[8]_i_5_n_0\ : STD_LOGIC;
  signal phase_count_reg : STD_LOGIC_VECTOR ( 25 downto 0 );
  signal \phase_count_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \phase_count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \^rx_packet_led\ : STD_LOGIC;
  signal s_axi_awaddr_1_sn_1 : STD_LOGIC;
  signal s_axi_awaddr_4_sn_1 : STD_LOGIC;
  signal s_axi_wstrb_0_sn_1 : STD_LOGIC;
  signal \^wdata_hold_reg[0]\ : STD_LOGIC;
  signal \NLW_phase_count_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \NLW_phase_count_reg[24]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \led_i_6__1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \phase[1]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \phase[2]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \phase[3]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \phase[5]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \phase[5]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \phase[6]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \phase[7]_i_3\ : label is "soft_lutpair13";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \phase_count_reg[0]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \phase_count_reg[8]_i_1\ : label is 11;
begin
  p_6_in <= \^p_6_in\;
  rx_packet_led <= \^rx_packet_led\;
  s_axi_awaddr_1_sp_1 <= s_axi_awaddr_1_sn_1;
  s_axi_awaddr_4_sp_1 <= s_axi_awaddr_4_sn_1;
  s_axi_wstrb_0_sp_1 <= s_axi_wstrb_0_sn_1;
  \wdata_hold_reg[0]\ <= \^wdata_hold_reg[0]\;
active_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"770077F0"
    )
        port map (
      I0 => led_i_5_n_0,
      I1 => led_i_2_n_0,
      I2 => \^wdata_hold_reg[0]\,
      I3 => active_reg_n_0,
      I4 => \phase_reg[0]_2\,
      O => active_i_1_n_0
    );
active_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => active_i_1_n_0,
      Q => active_reg_n_0,
      R => clear
    );
bresp_error_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"54545400"
    )
        port map (
      I0 => \pw_ticks_reg_reg[0]\,
      I1 => s_axi_wvalid,
      I2 => \phase_reg[0]_1\,
      I3 => aw_hold_valid,
      I4 => s_axi_awvalid,
      O => \^p_6_in\
    );
bresp_error_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000ACC0A"
    )
        port map (
      I0 => s_axi_awaddr(4),
      I1 => Q(4),
      I2 => s_axi_awaddr(5),
      I3 => aw_hold_valid,
      I4 => Q(5),
      O => s_axi_awaddr_4_sn_1
    );
bresp_error_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => Q(1),
      I2 => s_axi_awaddr(0),
      I3 => aw_hold_valid,
      I4 => Q(0),
      O => s_axi_awaddr_1_sn_1
    );
led_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF0C0C55000C0C"
    )
        port map (
      I0 => led_i_2_n_0,
      I1 => \^wdata_hold_reg[0]\,
      I2 => \phase_reg[0]_2\,
      I3 => led_i_5_n_0,
      I4 => active_reg_n_0,
      I5 => \^rx_packet_led\,
      O => led_i_1_n_0
    );
led_i_10: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => phase_count_reg(6),
      I1 => phase_count_reg(5),
      I2 => phase_count_reg(4),
      I3 => phase_count_reg(3),
      O => led_i_10_n_0
    );
led_i_11: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => led_i_12_n_0,
      I1 => phase_count_reg(11),
      I2 => phase_count_reg(8),
      I3 => phase_count_reg(7),
      I4 => led_i_13_n_0,
      O => led_i_11_n_0
    );
led_i_12: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => phase_count_reg(17),
      I1 => phase_count_reg(16),
      I2 => phase_count_reg(14),
      I3 => phase_count_reg(13),
      O => led_i_12_n_0
    );
led_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => phase_count_reg(18),
      I1 => phase_count_reg(21),
      I2 => phase_count_reg(23),
      I3 => phase_count_reg(22),
      I4 => phase_count_reg(25),
      I5 => phase_count_reg(24),
      O => led_i_13_n_0
    );
led_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => phase(4),
      I1 => phase(5),
      I2 => phase(6),
      I3 => phase(7),
      I4 => \led_i_6__1_n_0\,
      O => led_i_2_n_0
    );
\led_i_3__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8000000"
    )
        port map (
      I0 => \phase_reg[0]_0\(0),
      I1 => \phase_reg[0]_1\,
      I2 => s_axi_wdata(0),
      I3 => s_axi_wstrb_0_sn_1,
      I4 => led_i_8_n_0,
      O => \^wdata_hold_reg[0]\
    );
led_i_5: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => led_i_9_n_0,
      I1 => phase_count_reg(0),
      I2 => phase_count_reg(1),
      I3 => phase_count_reg(2),
      I4 => led_i_10_n_0,
      I5 => led_i_11_n_0,
      O => led_i_5_n_0
    );
\led_i_6__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => phase(0),
      I1 => phase(1),
      I2 => phase(3),
      I3 => phase(2),
      O => \led_i_6__1_n_0\
    );
led_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A808"
    )
        port map (
      I0 => \^p_6_in\,
      I1 => s_axi_wstrb(0),
      I2 => \phase_reg[0]_1\,
      I3 => led_i_3(0),
      O => s_axi_wstrb_0_sn_1
    );
led_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000B800"
    )
        port map (
      I0 => Q(3),
      I1 => aw_hold_valid,
      I2 => s_axi_awaddr(3),
      I3 => s_axi_awaddr_4_sn_1,
      I4 => s_axi_awaddr_1_sn_1,
      O => led_i_8_n_0
    );
led_i_9: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => phase_count_reg(9),
      I1 => phase_count_reg(10),
      I2 => phase_count_reg(12),
      I3 => phase_count_reg(15),
      I4 => phase_count_reg(20),
      I5 => phase_count_reg(19),
      O => led_i_9_n_0
    );
led_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => led_i_1_n_0,
      Q => \^rx_packet_led\,
      R => clear
    );
\phase[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33FF33FF440044F0"
    )
        port map (
      I0 => led_i_2_n_0,
      I1 => led_i_5_n_0,
      I2 => \^wdata_hold_reg[0]\,
      I3 => active_reg_n_0,
      I4 => \phase_reg[0]_2\,
      I5 => phase(0),
      O => \phase[0]_i_1_n_0\
    );
\phase[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => led_i_2_n_0,
      I1 => phase(0),
      I2 => phase(1),
      O => p_2_in(1)
    );
\phase[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1540"
    )
        port map (
      I0 => led_i_2_n_0,
      I1 => phase(0),
      I2 => phase(1),
      I3 => phase(2),
      O => p_2_in(2)
    );
\phase[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15554000"
    )
        port map (
      I0 => led_i_2_n_0,
      I1 => phase(2),
      I2 => phase(1),
      I3 => phase(0),
      I4 => phase(3),
      O => p_2_in(3)
    );
\phase[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00007FFF00008000"
    )
        port map (
      I0 => phase(2),
      I1 => phase(1),
      I2 => phase(0),
      I3 => phase(3),
      I4 => led_i_2_n_0,
      I5 => phase(4),
      O => p_2_in(4)
    );
\phase[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"12"
    )
        port map (
      I0 => \phase[5]_i_2_n_0\,
      I1 => led_i_2_n_0,
      I2 => phase(5),
      O => p_2_in(5)
    );
\phase[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => phase(4),
      I1 => phase(3),
      I2 => phase(0),
      I3 => phase(1),
      I4 => phase(2),
      O => \phase[5]_i_2_n_0\
    );
\phase[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"21"
    )
        port map (
      I0 => \phase[7]_i_4_n_0\,
      I1 => led_i_2_n_0,
      I2 => phase(6),
      O => p_2_in(6)
    );
\phase[7]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00022202FFFFFFFF"
    )
        port map (
      I0 => \^wdata_hold_reg[0]\,
      I1 => active_reg_n_0,
      I2 => s_axi_awaddr(2),
      I3 => aw_hold_valid,
      I4 => Q(2),
      I5 => s_axi_aresetn,
      O => \phase[7]_i_1__1_n_0\
    );
\phase[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => active_reg_n_0,
      I1 => led_i_5_n_0,
      O => phase_0
    );
\phase[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0B04"
    )
        port map (
      I0 => \phase[7]_i_4_n_0\,
      I1 => phase(6),
      I2 => led_i_2_n_0,
      I3 => phase(7),
      O => p_2_in(7)
    );
\phase[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => phase(2),
      I1 => phase(1),
      I2 => phase(0),
      I3 => phase(3),
      I4 => phase(4),
      I5 => phase(5),
      O => \phase[7]_i_4_n_0\
    );
\phase_count[0]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(0),
      I1 => led_i_5_n_0,
      O => \phase_count[0]_i_2_n_0\
    );
\phase_count[0]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(3),
      I1 => led_i_5_n_0,
      O => \phase_count[0]_i_3_n_0\
    );
\phase_count[0]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(2),
      I1 => led_i_5_n_0,
      O => \phase_count[0]_i_4_n_0\
    );
\phase_count[0]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(1),
      I1 => led_i_5_n_0,
      O => \phase_count[0]_i_5_n_0\
    );
\phase_count[0]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => phase_count_reg(0),
      I1 => led_i_5_n_0,
      O => \phase_count[0]_i_6_n_0\
    );
\phase_count[12]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(15),
      I1 => led_i_5_n_0,
      O => \phase_count[12]_i_2_n_0\
    );
\phase_count[12]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(14),
      I1 => led_i_5_n_0,
      O => \phase_count[12]_i_3_n_0\
    );
\phase_count[12]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(13),
      I1 => led_i_5_n_0,
      O => \phase_count[12]_i_4_n_0\
    );
\phase_count[12]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(12),
      I1 => led_i_5_n_0,
      O => \phase_count[12]_i_5_n_0\
    );
\phase_count[16]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(19),
      I1 => led_i_5_n_0,
      O => \phase_count[16]_i_2_n_0\
    );
\phase_count[16]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(18),
      I1 => led_i_5_n_0,
      O => \phase_count[16]_i_3_n_0\
    );
\phase_count[16]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(17),
      I1 => led_i_5_n_0,
      O => \phase_count[16]_i_4_n_0\
    );
\phase_count[16]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(16),
      I1 => led_i_5_n_0,
      O => \phase_count[16]_i_5_n_0\
    );
\phase_count[20]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(23),
      I1 => led_i_5_n_0,
      O => \phase_count[20]_i_2_n_0\
    );
\phase_count[20]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(22),
      I1 => led_i_5_n_0,
      O => \phase_count[20]_i_3_n_0\
    );
\phase_count[20]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(21),
      I1 => led_i_5_n_0,
      O => \phase_count[20]_i_4_n_0\
    );
\phase_count[20]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(20),
      I1 => led_i_5_n_0,
      O => \phase_count[20]_i_5_n_0\
    );
\phase_count[24]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(25),
      I1 => led_i_5_n_0,
      O => \phase_count[24]_i_2_n_0\
    );
\phase_count[24]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(24),
      I1 => led_i_5_n_0,
      O => \phase_count[24]_i_3_n_0\
    );
\phase_count[4]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(7),
      I1 => led_i_5_n_0,
      O => \phase_count[4]_i_2_n_0\
    );
\phase_count[4]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(6),
      I1 => led_i_5_n_0,
      O => \phase_count[4]_i_3_n_0\
    );
\phase_count[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(5),
      I1 => led_i_5_n_0,
      O => \phase_count[4]_i_4_n_0\
    );
\phase_count[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(4),
      I1 => led_i_5_n_0,
      O => \phase_count[4]_i_5_n_0\
    );
\phase_count[8]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(11),
      I1 => led_i_5_n_0,
      O => \phase_count[8]_i_2_n_0\
    );
\phase_count[8]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(10),
      I1 => led_i_5_n_0,
      O => \phase_count[8]_i_3_n_0\
    );
\phase_count[8]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(9),
      I1 => led_i_5_n_0,
      O => \phase_count[8]_i_4_n_0\
    );
\phase_count[8]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => phase_count_reg(8),
      I1 => led_i_5_n_0,
      O => \phase_count[8]_i_5_n_0\
    );
\phase_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1_n_7\,
      Q => phase_count_reg(0),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[0]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \phase_count_reg[0]_i_1_n_0\,
      CO(2) => \phase_count_reg[0]_i_1_n_1\,
      CO(1) => \phase_count_reg[0]_i_1_n_2\,
      CO(0) => \phase_count_reg[0]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \phase_count[0]_i_2_n_0\,
      O(3) => \phase_count_reg[0]_i_1_n_4\,
      O(2) => \phase_count_reg[0]_i_1_n_5\,
      O(1) => \phase_count_reg[0]_i_1_n_6\,
      O(0) => \phase_count_reg[0]_i_1_n_7\,
      S(3) => \phase_count[0]_i_3_n_0\,
      S(2) => \phase_count[0]_i_4_n_0\,
      S(1) => \phase_count[0]_i_5_n_0\,
      S(0) => \phase_count[0]_i_6_n_0\
    );
\phase_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1_n_5\,
      Q => phase_count_reg(10),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1_n_4\,
      Q => phase_count_reg(11),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1_n_7\,
      Q => phase_count_reg(12),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[8]_i_1_n_0\,
      CO(3) => \phase_count_reg[12]_i_1_n_0\,
      CO(2) => \phase_count_reg[12]_i_1_n_1\,
      CO(1) => \phase_count_reg[12]_i_1_n_2\,
      CO(0) => \phase_count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[12]_i_1_n_4\,
      O(2) => \phase_count_reg[12]_i_1_n_5\,
      O(1) => \phase_count_reg[12]_i_1_n_6\,
      O(0) => \phase_count_reg[12]_i_1_n_7\,
      S(3) => \phase_count[12]_i_2_n_0\,
      S(2) => \phase_count[12]_i_3_n_0\,
      S(1) => \phase_count[12]_i_4_n_0\,
      S(0) => \phase_count[12]_i_5_n_0\
    );
\phase_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1_n_6\,
      Q => phase_count_reg(13),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1_n_5\,
      Q => phase_count_reg(14),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[12]_i_1_n_4\,
      Q => phase_count_reg(15),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1_n_7\,
      Q => phase_count_reg(16),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[12]_i_1_n_0\,
      CO(3) => \phase_count_reg[16]_i_1_n_0\,
      CO(2) => \phase_count_reg[16]_i_1_n_1\,
      CO(1) => \phase_count_reg[16]_i_1_n_2\,
      CO(0) => \phase_count_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[16]_i_1_n_4\,
      O(2) => \phase_count_reg[16]_i_1_n_5\,
      O(1) => \phase_count_reg[16]_i_1_n_6\,
      O(0) => \phase_count_reg[16]_i_1_n_7\,
      S(3) => \phase_count[16]_i_2_n_0\,
      S(2) => \phase_count[16]_i_3_n_0\,
      S(1) => \phase_count[16]_i_4_n_0\,
      S(0) => \phase_count[16]_i_5_n_0\
    );
\phase_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1_n_6\,
      Q => phase_count_reg(17),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1_n_5\,
      Q => phase_count_reg(18),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[16]_i_1_n_4\,
      Q => phase_count_reg(19),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1_n_6\,
      Q => phase_count_reg(1),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1_n_7\,
      Q => phase_count_reg(20),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[16]_i_1_n_0\,
      CO(3) => \phase_count_reg[20]_i_1_n_0\,
      CO(2) => \phase_count_reg[20]_i_1_n_1\,
      CO(1) => \phase_count_reg[20]_i_1_n_2\,
      CO(0) => \phase_count_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[20]_i_1_n_4\,
      O(2) => \phase_count_reg[20]_i_1_n_5\,
      O(1) => \phase_count_reg[20]_i_1_n_6\,
      O(0) => \phase_count_reg[20]_i_1_n_7\,
      S(3) => \phase_count[20]_i_2_n_0\,
      S(2) => \phase_count[20]_i_3_n_0\,
      S(1) => \phase_count[20]_i_4_n_0\,
      S(0) => \phase_count[20]_i_5_n_0\
    );
\phase_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1_n_6\,
      Q => phase_count_reg(21),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1_n_5\,
      Q => phase_count_reg(22),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[20]_i_1_n_4\,
      Q => phase_count_reg(23),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[24]_i_1_n_7\,
      Q => phase_count_reg(24),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[20]_i_1_n_0\,
      CO(3 downto 1) => \NLW_phase_count_reg[24]_i_1_CO_UNCONNECTED\(3 downto 1),
      CO(0) => \phase_count_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 2) => \NLW_phase_count_reg[24]_i_1_O_UNCONNECTED\(3 downto 2),
      O(1) => \phase_count_reg[24]_i_1_n_6\,
      O(0) => \phase_count_reg[24]_i_1_n_7\,
      S(3 downto 2) => B"00",
      S(1) => \phase_count[24]_i_2_n_0\,
      S(0) => \phase_count[24]_i_3_n_0\
    );
\phase_count_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[24]_i_1_n_6\,
      Q => phase_count_reg(25),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1_n_5\,
      Q => phase_count_reg(2),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[0]_i_1_n_4\,
      Q => phase_count_reg(3),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1_n_7\,
      Q => phase_count_reg(4),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[0]_i_1_n_0\,
      CO(3) => \phase_count_reg[4]_i_1_n_0\,
      CO(2) => \phase_count_reg[4]_i_1_n_1\,
      CO(1) => \phase_count_reg[4]_i_1_n_2\,
      CO(0) => \phase_count_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[4]_i_1_n_4\,
      O(2) => \phase_count_reg[4]_i_1_n_5\,
      O(1) => \phase_count_reg[4]_i_1_n_6\,
      O(0) => \phase_count_reg[4]_i_1_n_7\,
      S(3) => \phase_count[4]_i_2_n_0\,
      S(2) => \phase_count[4]_i_3_n_0\,
      S(1) => \phase_count[4]_i_4_n_0\,
      S(0) => \phase_count[4]_i_5_n_0\
    );
\phase_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1_n_6\,
      Q => phase_count_reg(5),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1_n_5\,
      Q => phase_count_reg(6),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[4]_i_1_n_4\,
      Q => phase_count_reg(7),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1_n_7\,
      Q => phase_count_reg(8),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \phase_count_reg[4]_i_1_n_0\,
      CO(3) => \phase_count_reg[8]_i_1_n_0\,
      CO(2) => \phase_count_reg[8]_i_1_n_1\,
      CO(1) => \phase_count_reg[8]_i_1_n_2\,
      CO(0) => \phase_count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \phase_count_reg[8]_i_1_n_4\,
      O(2) => \phase_count_reg[8]_i_1_n_5\,
      O(1) => \phase_count_reg[8]_i_1_n_6\,
      O(0) => \phase_count_reg[8]_i_1_n_7\,
      S(3) => \phase_count[8]_i_2_n_0\,
      S(2) => \phase_count[8]_i_3_n_0\,
      S(1) => \phase_count[8]_i_4_n_0\,
      S(0) => \phase_count[8]_i_5_n_0\
    );
\phase_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_reg_n_0,
      D => \phase_count_reg[8]_i_1_n_6\,
      Q => phase_count_reg(9),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => \phase[0]_i_1_n_0\,
      Q => phase(0),
      R => clear
    );
\phase_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase_0,
      D => p_2_in(1),
      Q => phase(1),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase_0,
      D => p_2_in(2),
      Q => phase(2),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase_0,
      D => p_2_in(3),
      Q => phase(3),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase_0,
      D => p_2_in(4),
      Q => phase(4),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase_0,
      D => p_2_in(5),
      Q => phase(5),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase_0,
      D => p_2_in(6),
      Q => phase(6),
      R => \phase[7]_i_1__1_n_0\
    );
\phase_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => phase_0,
      D => p_2_in(7),
      Q => phase(7),
      R => \phase[7]_i_1__1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity radar_system_radar_axi_pulse_0_0_radar_pulse_timing is
  port (
    tx_gate_reg_0 : out STD_LOGIC;
    pulse_start : out STD_LOGIC;
    clear : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_araddr_0_sp_1 : out STD_LOGIC;
    s_axi_araddr_3_sp_1 : out STD_LOGIC;
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    busy_reg_0 : in STD_LOGIC;
    busy_reg_1 : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \active_pri_ticks_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    pulse_count_reg_reg : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of radar_system_radar_axi_pulse_0_0_radar_pulse_timing : entity is "radar_pulse_timing";
end radar_system_radar_axi_pulse_0_0_radar_pulse_timing;

architecture STRUCTURE of radar_system_radar_axi_pulse_0_0_radar_pulse_timing is
  signal active_pri_ticks : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \active_pri_ticks[31]_i_2_n_0\ : STD_LOGIC;
  signal active_pw_ticks : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal active_pw_ticks_0 : STD_LOGIC;
  signal busy_i_1_n_0 : STD_LOGIC;
  signal \^clear\ : STD_LOGIC;
  signal config_error_i_1_n_0 : STD_LOGIC;
  signal config_valid0 : STD_LOGIC;
  signal \config_valid0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__0_n_1\ : STD_LOGIC;
  signal \config_valid0_carry__0_n_2\ : STD_LOGIC;
  signal \config_valid0_carry__0_n_3\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__1_n_1\ : STD_LOGIC;
  signal \config_valid0_carry__1_n_2\ : STD_LOGIC;
  signal \config_valid0_carry__1_n_3\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \config_valid0_carry__2_n_1\ : STD_LOGIC;
  signal \config_valid0_carry__2_n_2\ : STD_LOGIC;
  signal \config_valid0_carry__2_n_3\ : STD_LOGIC;
  signal config_valid0_carry_i_1_n_0 : STD_LOGIC;
  signal config_valid0_carry_i_2_n_0 : STD_LOGIC;
  signal config_valid0_carry_i_3_n_0 : STD_LOGIC;
  signal config_valid0_carry_i_4_n_0 : STD_LOGIC;
  signal config_valid0_carry_i_5_n_0 : STD_LOGIC;
  signal config_valid0_carry_i_6_n_0 : STD_LOGIC;
  signal config_valid0_carry_i_7_n_0 : STD_LOGIC;
  signal config_valid0_carry_i_8_n_0 : STD_LOGIC;
  signal config_valid0_carry_n_0 : STD_LOGIC;
  signal config_valid0_carry_n_1 : STD_LOGIC;
  signal config_valid0_carry_n_2 : STD_LOGIC;
  signal config_valid0_carry_n_3 : STD_LOGIC;
  signal core_busy : STD_LOGIC;
  signal data2 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal period_count0 : STD_LOGIC;
  signal \period_count0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \period_count0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \period_count0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \period_count0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \period_count0_carry__0_n_0\ : STD_LOGIC;
  signal \period_count0_carry__0_n_1\ : STD_LOGIC;
  signal \period_count0_carry__0_n_2\ : STD_LOGIC;
  signal \period_count0_carry__0_n_3\ : STD_LOGIC;
  signal \period_count0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \period_count0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \period_count0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \period_count0_carry__1_n_2\ : STD_LOGIC;
  signal \period_count0_carry__1_n_3\ : STD_LOGIC;
  signal period_count0_carry_i_1_n_0 : STD_LOGIC;
  signal period_count0_carry_i_2_n_0 : STD_LOGIC;
  signal period_count0_carry_i_3_n_0 : STD_LOGIC;
  signal period_count0_carry_i_4_n_0 : STD_LOGIC;
  signal period_count0_carry_n_0 : STD_LOGIC;
  signal period_count0_carry_n_1 : STD_LOGIC;
  signal period_count0_carry_n_2 : STD_LOGIC;
  signal period_count0_carry_n_3 : STD_LOGIC;
  signal period_count1 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \period_count1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \period_count1_carry__0_n_0\ : STD_LOGIC;
  signal \period_count1_carry__0_n_1\ : STD_LOGIC;
  signal \period_count1_carry__0_n_2\ : STD_LOGIC;
  signal \period_count1_carry__0_n_3\ : STD_LOGIC;
  signal \period_count1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \period_count1_carry__1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__1_n_1\ : STD_LOGIC;
  signal \period_count1_carry__1_n_2\ : STD_LOGIC;
  signal \period_count1_carry__1_n_3\ : STD_LOGIC;
  signal \period_count1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \period_count1_carry__2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__2_n_1\ : STD_LOGIC;
  signal \period_count1_carry__2_n_2\ : STD_LOGIC;
  signal \period_count1_carry__2_n_3\ : STD_LOGIC;
  signal \period_count1_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \period_count1_carry__3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__3_n_1\ : STD_LOGIC;
  signal \period_count1_carry__3_n_2\ : STD_LOGIC;
  signal \period_count1_carry__3_n_3\ : STD_LOGIC;
  signal \period_count1_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \period_count1_carry__4_n_0\ : STD_LOGIC;
  signal \period_count1_carry__4_n_1\ : STD_LOGIC;
  signal \period_count1_carry__4_n_2\ : STD_LOGIC;
  signal \period_count1_carry__4_n_3\ : STD_LOGIC;
  signal \period_count1_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \period_count1_carry__5_n_0\ : STD_LOGIC;
  signal \period_count1_carry__5_n_1\ : STD_LOGIC;
  signal \period_count1_carry__5_n_2\ : STD_LOGIC;
  signal \period_count1_carry__5_n_3\ : STD_LOGIC;
  signal \period_count1_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \period_count1_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \period_count1_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \period_count1_carry__6_n_2\ : STD_LOGIC;
  signal \period_count1_carry__6_n_3\ : STD_LOGIC;
  signal period_count1_carry_i_1_n_0 : STD_LOGIC;
  signal period_count1_carry_i_2_n_0 : STD_LOGIC;
  signal period_count1_carry_i_3_n_0 : STD_LOGIC;
  signal period_count1_carry_i_4_n_0 : STD_LOGIC;
  signal period_count1_carry_n_0 : STD_LOGIC;
  signal period_count1_carry_n_1 : STD_LOGIC;
  signal period_count1_carry_n_2 : STD_LOGIC;
  signal period_count1_carry_n_3 : STD_LOGIC;
  signal \period_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \period_count[0]_i_3_n_0\ : STD_LOGIC;
  signal period_count_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \period_count_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \period_count_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \period_count_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \period_count_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \period_count_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \period_count_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \period_count_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \period_count_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \period_count_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \period_count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \period_count_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \period_count_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \period_count_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \period_count_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \period_count_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \period_count_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \period_count_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \period_count_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \period_count_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \period_count_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \period_count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal pulse_count : STD_LOGIC;
  signal \pulse_count0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__0_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__1_n_3\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_6_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_7_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_i_8_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_0\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_1\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_2\ : STD_LOGIC;
  signal \pulse_count0_carry__2_n_3\ : STD_LOGIC;
  signal pulse_count0_carry_i_1_n_0 : STD_LOGIC;
  signal pulse_count0_carry_i_2_n_0 : STD_LOGIC;
  signal pulse_count0_carry_i_3_n_0 : STD_LOGIC;
  signal pulse_count0_carry_i_4_n_0 : STD_LOGIC;
  signal pulse_count0_carry_i_5_n_0 : STD_LOGIC;
  signal pulse_count0_carry_i_6_n_0 : STD_LOGIC;
  signal pulse_count0_carry_i_7_n_0 : STD_LOGIC;
  signal pulse_count0_carry_i_8_n_0 : STD_LOGIC;
  signal pulse_count0_carry_n_0 : STD_LOGIC;
  signal pulse_count0_carry_n_1 : STD_LOGIC;
  signal pulse_count0_carry_n_2 : STD_LOGIC;
  signal pulse_count0_carry_n_3 : STD_LOGIC;
  signal pulse_count1 : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \pulse_count1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__0_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__0_n_1\ : STD_LOGIC;
  signal \pulse_count1_carry__0_n_2\ : STD_LOGIC;
  signal \pulse_count1_carry__0_n_3\ : STD_LOGIC;
  signal \pulse_count1_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__1_n_1\ : STD_LOGIC;
  signal \pulse_count1_carry__1_n_2\ : STD_LOGIC;
  signal \pulse_count1_carry__1_n_3\ : STD_LOGIC;
  signal \pulse_count1_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__2_n_1\ : STD_LOGIC;
  signal \pulse_count1_carry__2_n_2\ : STD_LOGIC;
  signal \pulse_count1_carry__2_n_3\ : STD_LOGIC;
  signal \pulse_count1_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__3_n_1\ : STD_LOGIC;
  signal \pulse_count1_carry__3_n_2\ : STD_LOGIC;
  signal \pulse_count1_carry__3_n_3\ : STD_LOGIC;
  signal \pulse_count1_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__4_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__4_n_1\ : STD_LOGIC;
  signal \pulse_count1_carry__4_n_2\ : STD_LOGIC;
  signal \pulse_count1_carry__4_n_3\ : STD_LOGIC;
  signal \pulse_count1_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__5_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__5_n_1\ : STD_LOGIC;
  signal \pulse_count1_carry__5_n_2\ : STD_LOGIC;
  signal \pulse_count1_carry__5_n_3\ : STD_LOGIC;
  signal \pulse_count1_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count1_carry__6_n_2\ : STD_LOGIC;
  signal \pulse_count1_carry__6_n_3\ : STD_LOGIC;
  signal pulse_count1_carry_i_1_n_0 : STD_LOGIC;
  signal pulse_count1_carry_i_2_n_0 : STD_LOGIC;
  signal pulse_count1_carry_i_3_n_0 : STD_LOGIC;
  signal pulse_count1_carry_i_4_n_0 : STD_LOGIC;
  signal pulse_count1_carry_n_0 : STD_LOGIC;
  signal pulse_count1_carry_n_1 : STD_LOGIC;
  signal pulse_count1_carry_n_2 : STD_LOGIC;
  signal pulse_count1_carry_n_3 : STD_LOGIC;
  signal \pulse_count[0]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count[0]_i_4_n_0\ : STD_LOGIC;
  signal pulse_count_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \pulse_count_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \pulse_count_reg[0]_i_3_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[0]_i_3_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[0]_i_3_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[0]_i_3_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[0]_i_3_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[0]_i_3_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[0]_i_3_n_7\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal pulse_start_i_1_n_0 : STD_LOGIC;
  signal s_axi_araddr_0_sn_1 : STD_LOGIC;
  signal s_axi_araddr_3_sn_1 : STD_LOGIC;
  signal \s_axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal tx_gate_i_10_n_0 : STD_LOGIC;
  signal tx_gate_i_11_n_0 : STD_LOGIC;
  signal tx_gate_i_12_n_0 : STD_LOGIC;
  signal tx_gate_i_13_n_0 : STD_LOGIC;
  signal tx_gate_i_1_n_0 : STD_LOGIC;
  signal tx_gate_i_2_n_0 : STD_LOGIC;
  signal tx_gate_i_3_n_0 : STD_LOGIC;
  signal tx_gate_i_4_n_0 : STD_LOGIC;
  signal tx_gate_i_5_n_0 : STD_LOGIC;
  signal tx_gate_i_6_n_0 : STD_LOGIC;
  signal tx_gate_i_7_n_0 : STD_LOGIC;
  signal tx_gate_i_8_n_0 : STD_LOGIC;
  signal tx_gate_i_9_n_0 : STD_LOGIC;
  signal \^tx_gate_reg_0\ : STD_LOGIC;
  signal NLW_config_valid0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_config_valid0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_config_valid0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_config_valid0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_period_count0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_period_count0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_period_count0_carry__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_period_count0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_period_count1_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_period_count1_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_period_count_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal NLW_pulse_count0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pulse_count0_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pulse_count0_carry__1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pulse_count0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pulse_count1_carry__6_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_pulse_count1_carry__6_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_pulse_count_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of config_valid0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \config_valid0_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \config_valid0_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \config_valid0_carry__2\ : label is 11;
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of period_count1_carry : label is 35;
  attribute ADDER_THRESHOLD of \period_count1_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \period_count1_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \period_count1_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \period_count1_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \period_count1_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \period_count1_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \period_count1_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \period_count_reg[0]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \period_count_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \period_count_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \period_count_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \period_count_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \period_count_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \period_count_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \period_count_reg[8]_i_1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of pulse_count0_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \pulse_count0_carry__0\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \pulse_count0_carry__1\ : label is 11;
  attribute COMPARATOR_THRESHOLD of \pulse_count0_carry__2\ : label is 11;
  attribute ADDER_THRESHOLD of pulse_count1_carry : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count1_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count1_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count1_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count1_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count1_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count1_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count1_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \pulse_count_reg[0]_i_3\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of pulse_start_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of tx_gate_i_2 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of tx_gate_i_4 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of tx_gate_i_5 : label is "soft_lutpair0";
begin
  clear <= \^clear\;
  s_axi_araddr_0_sp_1 <= s_axi_araddr_0_sn_1;
  s_axi_araddr_3_sp_1 <= s_axi_araddr_3_sn_1;
  tx_gate_reg_0 <= \^tx_gate_reg_0\;
\active_pri_ticks[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => busy_reg_0,
      I1 => \active_pri_ticks[31]_i_2_n_0\,
      O => active_pw_ticks_0
    );
\active_pri_ticks[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF01FFFFFF"
    )
        port map (
      I0 => tx_gate_i_8_n_0,
      I1 => tx_gate_i_7_n_0,
      I2 => tx_gate_i_6_n_0,
      I3 => config_valid0,
      I4 => busy_reg_1,
      I5 => core_busy,
      O => \active_pri_ticks[31]_i_2_n_0\
    );
\active_pri_ticks_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(0),
      Q => active_pri_ticks(0),
      R => \^clear\
    );
\active_pri_ticks_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(10),
      Q => active_pri_ticks(10),
      R => \^clear\
    );
\active_pri_ticks_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(11),
      Q => active_pri_ticks(11),
      R => \^clear\
    );
\active_pri_ticks_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(12),
      Q => active_pri_ticks(12),
      R => \^clear\
    );
\active_pri_ticks_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(13),
      Q => active_pri_ticks(13),
      R => \^clear\
    );
\active_pri_ticks_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(14),
      Q => active_pri_ticks(14),
      R => \^clear\
    );
\active_pri_ticks_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(15),
      Q => active_pri_ticks(15),
      R => \^clear\
    );
\active_pri_ticks_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(16),
      Q => active_pri_ticks(16),
      R => \^clear\
    );
\active_pri_ticks_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(17),
      Q => active_pri_ticks(17),
      R => \^clear\
    );
\active_pri_ticks_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(18),
      Q => active_pri_ticks(18),
      R => \^clear\
    );
\active_pri_ticks_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(19),
      Q => active_pri_ticks(19),
      R => \^clear\
    );
\active_pri_ticks_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(1),
      Q => active_pri_ticks(1),
      R => \^clear\
    );
\active_pri_ticks_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(20),
      Q => active_pri_ticks(20),
      R => \^clear\
    );
\active_pri_ticks_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(21),
      Q => active_pri_ticks(21),
      R => \^clear\
    );
\active_pri_ticks_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(22),
      Q => active_pri_ticks(22),
      R => \^clear\
    );
\active_pri_ticks_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(23),
      Q => active_pri_ticks(23),
      R => \^clear\
    );
\active_pri_ticks_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(24),
      Q => active_pri_ticks(24),
      R => \^clear\
    );
\active_pri_ticks_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(25),
      Q => active_pri_ticks(25),
      R => \^clear\
    );
\active_pri_ticks_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(26),
      Q => active_pri_ticks(26),
      R => \^clear\
    );
\active_pri_ticks_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(27),
      Q => active_pri_ticks(27),
      R => \^clear\
    );
\active_pri_ticks_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(28),
      Q => active_pri_ticks(28),
      R => \^clear\
    );
\active_pri_ticks_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(29),
      Q => active_pri_ticks(29),
      R => \^clear\
    );
\active_pri_ticks_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(2),
      Q => active_pri_ticks(2),
      R => \^clear\
    );
\active_pri_ticks_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(30),
      Q => active_pri_ticks(30),
      R => \^clear\
    );
\active_pri_ticks_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(31),
      Q => active_pri_ticks(31),
      R => \^clear\
    );
\active_pri_ticks_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(3),
      Q => active_pri_ticks(3),
      R => \^clear\
    );
\active_pri_ticks_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(4),
      Q => active_pri_ticks(4),
      R => \^clear\
    );
\active_pri_ticks_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(5),
      Q => active_pri_ticks(5),
      R => \^clear\
    );
\active_pri_ticks_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(6),
      Q => active_pri_ticks(6),
      R => \^clear\
    );
\active_pri_ticks_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(7),
      Q => active_pri_ticks(7),
      R => \^clear\
    );
\active_pri_ticks_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(8),
      Q => active_pri_ticks(8),
      R => \^clear\
    );
\active_pri_ticks_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => \active_pri_ticks_reg[31]_0\(9),
      Q => active_pri_ticks(9),
      R => \^clear\
    );
\active_pw_ticks_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(0),
      Q => active_pw_ticks(0),
      R => \^clear\
    );
\active_pw_ticks_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(10),
      Q => active_pw_ticks(10),
      R => \^clear\
    );
\active_pw_ticks_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(11),
      Q => active_pw_ticks(11),
      R => \^clear\
    );
\active_pw_ticks_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(12),
      Q => active_pw_ticks(12),
      R => \^clear\
    );
\active_pw_ticks_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(13),
      Q => active_pw_ticks(13),
      R => \^clear\
    );
\active_pw_ticks_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(14),
      Q => active_pw_ticks(14),
      R => \^clear\
    );
\active_pw_ticks_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(15),
      Q => active_pw_ticks(15),
      R => \^clear\
    );
\active_pw_ticks_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(16),
      Q => active_pw_ticks(16),
      R => \^clear\
    );
\active_pw_ticks_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(17),
      Q => active_pw_ticks(17),
      R => \^clear\
    );
\active_pw_ticks_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(18),
      Q => active_pw_ticks(18),
      R => \^clear\
    );
\active_pw_ticks_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(19),
      Q => active_pw_ticks(19),
      R => \^clear\
    );
\active_pw_ticks_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(1),
      Q => active_pw_ticks(1),
      R => \^clear\
    );
\active_pw_ticks_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(20),
      Q => active_pw_ticks(20),
      R => \^clear\
    );
\active_pw_ticks_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(21),
      Q => active_pw_ticks(21),
      R => \^clear\
    );
\active_pw_ticks_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(22),
      Q => active_pw_ticks(22),
      R => \^clear\
    );
\active_pw_ticks_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(23),
      Q => active_pw_ticks(23),
      R => \^clear\
    );
\active_pw_ticks_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(24),
      Q => active_pw_ticks(24),
      R => \^clear\
    );
\active_pw_ticks_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(25),
      Q => active_pw_ticks(25),
      R => \^clear\
    );
\active_pw_ticks_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(26),
      Q => active_pw_ticks(26),
      R => \^clear\
    );
\active_pw_ticks_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(27),
      Q => active_pw_ticks(27),
      R => \^clear\
    );
\active_pw_ticks_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(28),
      Q => active_pw_ticks(28),
      R => \^clear\
    );
\active_pw_ticks_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(29),
      Q => active_pw_ticks(29),
      R => \^clear\
    );
\active_pw_ticks_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(2),
      Q => active_pw_ticks(2),
      R => \^clear\
    );
\active_pw_ticks_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(30),
      Q => active_pw_ticks(30),
      R => \^clear\
    );
\active_pw_ticks_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(31),
      Q => active_pw_ticks(31),
      R => \^clear\
    );
\active_pw_ticks_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(3),
      Q => active_pw_ticks(3),
      R => \^clear\
    );
\active_pw_ticks_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(4),
      Q => active_pw_ticks(4),
      R => \^clear\
    );
\active_pw_ticks_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(5),
      Q => active_pw_ticks(5),
      R => \^clear\
    );
\active_pw_ticks_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(6),
      Q => active_pw_ticks(6),
      R => \^clear\
    );
\active_pw_ticks_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(7),
      Q => active_pw_ticks(7),
      R => \^clear\
    );
\active_pw_ticks_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(8),
      Q => active_pw_ticks(8),
      R => \^clear\
    );
\active_pw_ticks_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => active_pw_ticks_0,
      D => Q(9),
      Q => active_pw_ticks(9),
      R => \^clear\
    );
bresp_error_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_aresetn,
      O => \^clear\
    );
busy_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000F400"
    )
        port map (
      I0 => tx_gate_i_3_n_0,
      I1 => busy_reg_1,
      I2 => core_busy,
      I3 => s_axi_aresetn,
      I4 => busy_reg_0,
      O => busy_i_1_n_0
    );
busy_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => busy_i_1_n_0,
      Q => core_busy,
      R => '0'
    );
config_error_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F000F400F0000000"
    )
        port map (
      I0 => core_busy,
      I1 => busy_reg_1,
      I2 => data2(1),
      I3 => s_axi_aresetn,
      I4 => busy_reg_0,
      I5 => \active_pri_ticks[31]_i_2_n_0\,
      O => config_error_i_1_n_0
    );
config_error_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => config_error_i_1_n_0,
      Q => data2(1),
      R => '0'
    );
config_valid0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => config_valid0_carry_n_0,
      CO(2) => config_valid0_carry_n_1,
      CO(1) => config_valid0_carry_n_2,
      CO(0) => config_valid0_carry_n_3,
      CYINIT => '0',
      DI(3) => config_valid0_carry_i_1_n_0,
      DI(2) => config_valid0_carry_i_2_n_0,
      DI(1) => config_valid0_carry_i_3_n_0,
      DI(0) => config_valid0_carry_i_4_n_0,
      O(3 downto 0) => NLW_config_valid0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => config_valid0_carry_i_5_n_0,
      S(2) => config_valid0_carry_i_6_n_0,
      S(1) => config_valid0_carry_i_7_n_0,
      S(0) => config_valid0_carry_i_8_n_0
    );
\config_valid0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => config_valid0_carry_n_0,
      CO(3) => \config_valid0_carry__0_n_0\,
      CO(2) => \config_valid0_carry__0_n_1\,
      CO(1) => \config_valid0_carry__0_n_2\,
      CO(0) => \config_valid0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \config_valid0_carry__0_i_1_n_0\,
      DI(2) => \config_valid0_carry__0_i_2_n_0\,
      DI(1) => \config_valid0_carry__0_i_3_n_0\,
      DI(0) => \config_valid0_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_config_valid0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \config_valid0_carry__0_i_5_n_0\,
      S(2) => \config_valid0_carry__0_i_6_n_0\,
      S(1) => \config_valid0_carry__0_i_7_n_0\,
      S(0) => \config_valid0_carry__0_i_8_n_0\
    );
\config_valid0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(15),
      I1 => Q(15),
      I2 => \active_pri_ticks_reg[31]_0\(14),
      I3 => Q(14),
      O => \config_valid0_carry__0_i_1_n_0\
    );
\config_valid0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(13),
      I1 => Q(13),
      I2 => \active_pri_ticks_reg[31]_0\(12),
      I3 => Q(12),
      O => \config_valid0_carry__0_i_2_n_0\
    );
\config_valid0_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(11),
      I1 => Q(11),
      I2 => \active_pri_ticks_reg[31]_0\(10),
      I3 => Q(10),
      O => \config_valid0_carry__0_i_3_n_0\
    );
\config_valid0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(9),
      I1 => Q(9),
      I2 => \active_pri_ticks_reg[31]_0\(8),
      I3 => Q(8),
      O => \config_valid0_carry__0_i_4_n_0\
    );
\config_valid0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(14),
      I1 => Q(14),
      I2 => Q(15),
      I3 => \active_pri_ticks_reg[31]_0\(15),
      O => \config_valid0_carry__0_i_5_n_0\
    );
\config_valid0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(12),
      I1 => Q(12),
      I2 => Q(13),
      I3 => \active_pri_ticks_reg[31]_0\(13),
      O => \config_valid0_carry__0_i_6_n_0\
    );
\config_valid0_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(10),
      I1 => Q(10),
      I2 => Q(11),
      I3 => \active_pri_ticks_reg[31]_0\(11),
      O => \config_valid0_carry__0_i_7_n_0\
    );
\config_valid0_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(8),
      I1 => Q(8),
      I2 => Q(9),
      I3 => \active_pri_ticks_reg[31]_0\(9),
      O => \config_valid0_carry__0_i_8_n_0\
    );
\config_valid0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \config_valid0_carry__0_n_0\,
      CO(3) => \config_valid0_carry__1_n_0\,
      CO(2) => \config_valid0_carry__1_n_1\,
      CO(1) => \config_valid0_carry__1_n_2\,
      CO(0) => \config_valid0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \config_valid0_carry__1_i_1_n_0\,
      DI(2) => \config_valid0_carry__1_i_2_n_0\,
      DI(1) => \config_valid0_carry__1_i_3_n_0\,
      DI(0) => \config_valid0_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_config_valid0_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \config_valid0_carry__1_i_5_n_0\,
      S(2) => \config_valid0_carry__1_i_6_n_0\,
      S(1) => \config_valid0_carry__1_i_7_n_0\,
      S(0) => \config_valid0_carry__1_i_8_n_0\
    );
\config_valid0_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(23),
      I1 => Q(23),
      I2 => \active_pri_ticks_reg[31]_0\(22),
      I3 => Q(22),
      O => \config_valid0_carry__1_i_1_n_0\
    );
\config_valid0_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(21),
      I1 => Q(21),
      I2 => \active_pri_ticks_reg[31]_0\(20),
      I3 => Q(20),
      O => \config_valid0_carry__1_i_2_n_0\
    );
\config_valid0_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(19),
      I1 => Q(19),
      I2 => \active_pri_ticks_reg[31]_0\(18),
      I3 => Q(18),
      O => \config_valid0_carry__1_i_3_n_0\
    );
\config_valid0_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(17),
      I1 => Q(17),
      I2 => \active_pri_ticks_reg[31]_0\(16),
      I3 => Q(16),
      O => \config_valid0_carry__1_i_4_n_0\
    );
\config_valid0_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(22),
      I1 => Q(22),
      I2 => Q(23),
      I3 => \active_pri_ticks_reg[31]_0\(23),
      O => \config_valid0_carry__1_i_5_n_0\
    );
\config_valid0_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(20),
      I1 => Q(20),
      I2 => Q(21),
      I3 => \active_pri_ticks_reg[31]_0\(21),
      O => \config_valid0_carry__1_i_6_n_0\
    );
\config_valid0_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(18),
      I1 => Q(18),
      I2 => Q(19),
      I3 => \active_pri_ticks_reg[31]_0\(19),
      O => \config_valid0_carry__1_i_7_n_0\
    );
\config_valid0_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(16),
      I1 => Q(16),
      I2 => Q(17),
      I3 => \active_pri_ticks_reg[31]_0\(17),
      O => \config_valid0_carry__1_i_8_n_0\
    );
\config_valid0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \config_valid0_carry__1_n_0\,
      CO(3) => config_valid0,
      CO(2) => \config_valid0_carry__2_n_1\,
      CO(1) => \config_valid0_carry__2_n_2\,
      CO(0) => \config_valid0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \config_valid0_carry__2_i_1_n_0\,
      DI(2) => \config_valid0_carry__2_i_2_n_0\,
      DI(1) => \config_valid0_carry__2_i_3_n_0\,
      DI(0) => \config_valid0_carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_config_valid0_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \config_valid0_carry__2_i_5_n_0\,
      S(2) => \config_valid0_carry__2_i_6_n_0\,
      S(1) => \config_valid0_carry__2_i_7_n_0\,
      S(0) => \config_valid0_carry__2_i_8_n_0\
    );
\config_valid0_carry__2_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(31),
      I1 => Q(31),
      I2 => \active_pri_ticks_reg[31]_0\(30),
      I3 => Q(30),
      O => \config_valid0_carry__2_i_1_n_0\
    );
\config_valid0_carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(29),
      I1 => Q(29),
      I2 => \active_pri_ticks_reg[31]_0\(28),
      I3 => Q(28),
      O => \config_valid0_carry__2_i_2_n_0\
    );
\config_valid0_carry__2_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(27),
      I1 => Q(27),
      I2 => \active_pri_ticks_reg[31]_0\(26),
      I3 => Q(26),
      O => \config_valid0_carry__2_i_3_n_0\
    );
\config_valid0_carry__2_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(25),
      I1 => Q(25),
      I2 => \active_pri_ticks_reg[31]_0\(24),
      I3 => Q(24),
      O => \config_valid0_carry__2_i_4_n_0\
    );
\config_valid0_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(31),
      I1 => Q(31),
      I2 => Q(30),
      I3 => \active_pri_ticks_reg[31]_0\(30),
      O => \config_valid0_carry__2_i_5_n_0\
    );
\config_valid0_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(28),
      I1 => Q(28),
      I2 => Q(29),
      I3 => \active_pri_ticks_reg[31]_0\(29),
      O => \config_valid0_carry__2_i_6_n_0\
    );
\config_valid0_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(26),
      I1 => Q(26),
      I2 => Q(27),
      I3 => \active_pri_ticks_reg[31]_0\(27),
      O => \config_valid0_carry__2_i_7_n_0\
    );
\config_valid0_carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(24),
      I1 => Q(24),
      I2 => Q(25),
      I3 => \active_pri_ticks_reg[31]_0\(25),
      O => \config_valid0_carry__2_i_8_n_0\
    );
config_valid0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(7),
      I1 => Q(7),
      I2 => \active_pri_ticks_reg[31]_0\(6),
      I3 => Q(6),
      O => config_valid0_carry_i_1_n_0
    );
config_valid0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(5),
      I1 => Q(5),
      I2 => \active_pri_ticks_reg[31]_0\(4),
      I3 => Q(4),
      O => config_valid0_carry_i_2_n_0
    );
config_valid0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(3),
      I1 => Q(3),
      I2 => \active_pri_ticks_reg[31]_0\(2),
      I3 => Q(2),
      O => config_valid0_carry_i_3_n_0
    );
config_valid0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(1),
      I1 => Q(1),
      I2 => \active_pri_ticks_reg[31]_0\(0),
      I3 => Q(0),
      O => config_valid0_carry_i_4_n_0
    );
config_valid0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(6),
      I1 => Q(6),
      I2 => Q(7),
      I3 => \active_pri_ticks_reg[31]_0\(7),
      O => config_valid0_carry_i_5_n_0
    );
config_valid0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(4),
      I1 => Q(4),
      I2 => Q(5),
      I3 => \active_pri_ticks_reg[31]_0\(5),
      O => config_valid0_carry_i_6_n_0
    );
config_valid0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(2),
      I1 => Q(2),
      I2 => Q(3),
      I3 => \active_pri_ticks_reg[31]_0\(3),
      O => config_valid0_carry_i_7_n_0
    );
config_valid0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(0),
      I1 => Q(0),
      I2 => Q(1),
      I3 => \active_pri_ticks_reg[31]_0\(1),
      O => config_valid0_carry_i_8_n_0
    );
period_count0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => period_count0_carry_n_0,
      CO(2) => period_count0_carry_n_1,
      CO(1) => period_count0_carry_n_2,
      CO(0) => period_count0_carry_n_3,
      CYINIT => '1',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => NLW_period_count0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => period_count0_carry_i_1_n_0,
      S(2) => period_count0_carry_i_2_n_0,
      S(1) => period_count0_carry_i_3_n_0,
      S(0) => period_count0_carry_i_4_n_0
    );
\period_count0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => period_count0_carry_n_0,
      CO(3) => \period_count0_carry__0_n_0\,
      CO(2) => \period_count0_carry__0_n_1\,
      CO(1) => \period_count0_carry__0_n_2\,
      CO(0) => \period_count0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_period_count0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \period_count0_carry__0_i_1_n_0\,
      S(2) => \period_count0_carry__0_i_2_n_0\,
      S(1) => \period_count0_carry__0_i_3_n_0\,
      S(0) => \period_count0_carry__0_i_4_n_0\
    );
\period_count0_carry__0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(21),
      I1 => period_count1(21),
      I2 => period_count_reg(22),
      I3 => period_count1(22),
      I4 => period_count1(23),
      I5 => period_count_reg(23),
      O => \period_count0_carry__0_i_1_n_0\
    );
\period_count0_carry__0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(18),
      I1 => period_count1(18),
      I2 => period_count_reg(19),
      I3 => period_count1(19),
      I4 => period_count1(20),
      I5 => period_count_reg(20),
      O => \period_count0_carry__0_i_2_n_0\
    );
\period_count0_carry__0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(15),
      I1 => period_count1(15),
      I2 => period_count_reg(16),
      I3 => period_count1(16),
      I4 => period_count1(17),
      I5 => period_count_reg(17),
      O => \period_count0_carry__0_i_3_n_0\
    );
\period_count0_carry__0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(12),
      I1 => period_count1(12),
      I2 => period_count_reg(13),
      I3 => period_count1(13),
      I4 => period_count1(14),
      I5 => period_count_reg(14),
      O => \period_count0_carry__0_i_4_n_0\
    );
\period_count0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count0_carry__0_n_0\,
      CO(3) => \NLW_period_count0_carry__1_CO_UNCONNECTED\(3),
      CO(2) => period_count0,
      CO(1) => \period_count0_carry__1_n_2\,
      CO(0) => \period_count0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \NLW_period_count0_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => '0',
      S(2) => \period_count0_carry__1_i_1_n_0\,
      S(1) => \period_count0_carry__1_i_2_n_0\,
      S(0) => \period_count0_carry__1_i_3_n_0\
    );
\period_count0_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => period_count_reg(30),
      I1 => period_count1(30),
      I2 => period_count1(31),
      I3 => period_count_reg(31),
      O => \period_count0_carry__1_i_1_n_0\
    );
\period_count0_carry__1_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(27),
      I1 => period_count1(27),
      I2 => period_count_reg(28),
      I3 => period_count1(28),
      I4 => period_count1(29),
      I5 => period_count_reg(29),
      O => \period_count0_carry__1_i_2_n_0\
    );
\period_count0_carry__1_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(24),
      I1 => period_count1(24),
      I2 => period_count_reg(25),
      I3 => period_count1(25),
      I4 => period_count1(26),
      I5 => period_count_reg(26),
      O => \period_count0_carry__1_i_3_n_0\
    );
period_count0_carry_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(9),
      I1 => period_count1(9),
      I2 => period_count_reg(10),
      I3 => period_count1(10),
      I4 => period_count1(11),
      I5 => period_count_reg(11),
      O => period_count0_carry_i_1_n_0
    );
period_count0_carry_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(6),
      I1 => period_count1(6),
      I2 => period_count_reg(7),
      I3 => period_count1(7),
      I4 => period_count1(8),
      I5 => period_count_reg(8),
      O => period_count0_carry_i_2_n_0
    );
period_count0_carry_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => period_count_reg(3),
      I1 => period_count1(3),
      I2 => period_count_reg(4),
      I3 => period_count1(4),
      I4 => period_count1(5),
      I5 => period_count_reg(5),
      O => period_count0_carry_i_3_n_0
    );
period_count0_carry_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6006000000006006"
    )
        port map (
      I0 => active_pri_ticks(0),
      I1 => period_count_reg(0),
      I2 => period_count_reg(1),
      I3 => period_count1(1),
      I4 => period_count1(2),
      I5 => period_count_reg(2),
      O => period_count0_carry_i_4_n_0
    );
period_count1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => period_count1_carry_n_0,
      CO(2) => period_count1_carry_n_1,
      CO(1) => period_count1_carry_n_2,
      CO(0) => period_count1_carry_n_3,
      CYINIT => active_pri_ticks(0),
      DI(3 downto 0) => active_pri_ticks(4 downto 1),
      O(3 downto 0) => period_count1(4 downto 1),
      S(3) => period_count1_carry_i_1_n_0,
      S(2) => period_count1_carry_i_2_n_0,
      S(1) => period_count1_carry_i_3_n_0,
      S(0) => period_count1_carry_i_4_n_0
    );
\period_count1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => period_count1_carry_n_0,
      CO(3) => \period_count1_carry__0_n_0\,
      CO(2) => \period_count1_carry__0_n_1\,
      CO(1) => \period_count1_carry__0_n_2\,
      CO(0) => \period_count1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pri_ticks(8 downto 5),
      O(3 downto 0) => period_count1(8 downto 5),
      S(3) => \period_count1_carry__0_i_1_n_0\,
      S(2) => \period_count1_carry__0_i_2_n_0\,
      S(1) => \period_count1_carry__0_i_3_n_0\,
      S(0) => \period_count1_carry__0_i_4_n_0\
    );
\period_count1_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(8),
      O => \period_count1_carry__0_i_1_n_0\
    );
\period_count1_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(7),
      O => \period_count1_carry__0_i_2_n_0\
    );
\period_count1_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(6),
      O => \period_count1_carry__0_i_3_n_0\
    );
\period_count1_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(5),
      O => \period_count1_carry__0_i_4_n_0\
    );
\period_count1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count1_carry__0_n_0\,
      CO(3) => \period_count1_carry__1_n_0\,
      CO(2) => \period_count1_carry__1_n_1\,
      CO(1) => \period_count1_carry__1_n_2\,
      CO(0) => \period_count1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pri_ticks(12 downto 9),
      O(3 downto 0) => period_count1(12 downto 9),
      S(3) => \period_count1_carry__1_i_1_n_0\,
      S(2) => \period_count1_carry__1_i_2_n_0\,
      S(1) => \period_count1_carry__1_i_3_n_0\,
      S(0) => \period_count1_carry__1_i_4_n_0\
    );
\period_count1_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(12),
      O => \period_count1_carry__1_i_1_n_0\
    );
\period_count1_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(11),
      O => \period_count1_carry__1_i_2_n_0\
    );
\period_count1_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(10),
      O => \period_count1_carry__1_i_3_n_0\
    );
\period_count1_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(9),
      O => \period_count1_carry__1_i_4_n_0\
    );
\period_count1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count1_carry__1_n_0\,
      CO(3) => \period_count1_carry__2_n_0\,
      CO(2) => \period_count1_carry__2_n_1\,
      CO(1) => \period_count1_carry__2_n_2\,
      CO(0) => \period_count1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pri_ticks(16 downto 13),
      O(3 downto 0) => period_count1(16 downto 13),
      S(3) => \period_count1_carry__2_i_1_n_0\,
      S(2) => \period_count1_carry__2_i_2_n_0\,
      S(1) => \period_count1_carry__2_i_3_n_0\,
      S(0) => \period_count1_carry__2_i_4_n_0\
    );
\period_count1_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(16),
      O => \period_count1_carry__2_i_1_n_0\
    );
\period_count1_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(15),
      O => \period_count1_carry__2_i_2_n_0\
    );
\period_count1_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(14),
      O => \period_count1_carry__2_i_3_n_0\
    );
\period_count1_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(13),
      O => \period_count1_carry__2_i_4_n_0\
    );
\period_count1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count1_carry__2_n_0\,
      CO(3) => \period_count1_carry__3_n_0\,
      CO(2) => \period_count1_carry__3_n_1\,
      CO(1) => \period_count1_carry__3_n_2\,
      CO(0) => \period_count1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pri_ticks(20 downto 17),
      O(3 downto 0) => period_count1(20 downto 17),
      S(3) => \period_count1_carry__3_i_1_n_0\,
      S(2) => \period_count1_carry__3_i_2_n_0\,
      S(1) => \period_count1_carry__3_i_3_n_0\,
      S(0) => \period_count1_carry__3_i_4_n_0\
    );
\period_count1_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(20),
      O => \period_count1_carry__3_i_1_n_0\
    );
\period_count1_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(19),
      O => \period_count1_carry__3_i_2_n_0\
    );
\period_count1_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(18),
      O => \period_count1_carry__3_i_3_n_0\
    );
\period_count1_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(17),
      O => \period_count1_carry__3_i_4_n_0\
    );
\period_count1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count1_carry__3_n_0\,
      CO(3) => \period_count1_carry__4_n_0\,
      CO(2) => \period_count1_carry__4_n_1\,
      CO(1) => \period_count1_carry__4_n_2\,
      CO(0) => \period_count1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pri_ticks(24 downto 21),
      O(3 downto 0) => period_count1(24 downto 21),
      S(3) => \period_count1_carry__4_i_1_n_0\,
      S(2) => \period_count1_carry__4_i_2_n_0\,
      S(1) => \period_count1_carry__4_i_3_n_0\,
      S(0) => \period_count1_carry__4_i_4_n_0\
    );
\period_count1_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(24),
      O => \period_count1_carry__4_i_1_n_0\
    );
\period_count1_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(23),
      O => \period_count1_carry__4_i_2_n_0\
    );
\period_count1_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(22),
      O => \period_count1_carry__4_i_3_n_0\
    );
\period_count1_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(21),
      O => \period_count1_carry__4_i_4_n_0\
    );
\period_count1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count1_carry__4_n_0\,
      CO(3) => \period_count1_carry__5_n_0\,
      CO(2) => \period_count1_carry__5_n_1\,
      CO(1) => \period_count1_carry__5_n_2\,
      CO(0) => \period_count1_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pri_ticks(28 downto 25),
      O(3 downto 0) => period_count1(28 downto 25),
      S(3) => \period_count1_carry__5_i_1_n_0\,
      S(2) => \period_count1_carry__5_i_2_n_0\,
      S(1) => \period_count1_carry__5_i_3_n_0\,
      S(0) => \period_count1_carry__5_i_4_n_0\
    );
\period_count1_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(28),
      O => \period_count1_carry__5_i_1_n_0\
    );
\period_count1_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(27),
      O => \period_count1_carry__5_i_2_n_0\
    );
\period_count1_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(26),
      O => \period_count1_carry__5_i_3_n_0\
    );
\period_count1_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(25),
      O => \period_count1_carry__5_i_4_n_0\
    );
\period_count1_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count1_carry__5_n_0\,
      CO(3 downto 2) => \NLW_period_count1_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \period_count1_carry__6_n_2\,
      CO(0) => \period_count1_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => active_pri_ticks(30 downto 29),
      O(3) => \NLW_period_count1_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => period_count1(31 downto 29),
      S(3) => '0',
      S(2) => \period_count1_carry__6_i_1_n_0\,
      S(1) => \period_count1_carry__6_i_2_n_0\,
      S(0) => \period_count1_carry__6_i_3_n_0\
    );
\period_count1_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(31),
      O => \period_count1_carry__6_i_1_n_0\
    );
\period_count1_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(30),
      O => \period_count1_carry__6_i_2_n_0\
    );
\period_count1_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(29),
      O => \period_count1_carry__6_i_3_n_0\
    );
period_count1_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(4),
      O => period_count1_carry_i_1_n_0
    );
period_count1_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(3),
      O => period_count1_carry_i_2_n_0
    );
period_count1_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(2),
      O => period_count1_carry_i_3_n_0
    );
period_count1_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pri_ticks(1),
      O => period_count1_carry_i_4_n_0
    );
\period_count[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFD5FF"
    )
        port map (
      I0 => \active_pri_ticks[31]_i_2_n_0\,
      I1 => period_count0,
      I2 => core_busy,
      I3 => s_axi_aresetn,
      I4 => busy_reg_0,
      O => \period_count[0]_i_1_n_0\
    );
\period_count[0]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => period_count_reg(0),
      O => \period_count[0]_i_3_n_0\
    );
\period_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[0]_i_2_n_7\,
      Q => period_count_reg(0),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \period_count_reg[0]_i_2_n_0\,
      CO(2) => \period_count_reg[0]_i_2_n_1\,
      CO(1) => \period_count_reg[0]_i_2_n_2\,
      CO(0) => \period_count_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \period_count_reg[0]_i_2_n_4\,
      O(2) => \period_count_reg[0]_i_2_n_5\,
      O(1) => \period_count_reg[0]_i_2_n_6\,
      O(0) => \period_count_reg[0]_i_2_n_7\,
      S(3 downto 1) => period_count_reg(3 downto 1),
      S(0) => \period_count[0]_i_3_n_0\
    );
\period_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[8]_i_1_n_5\,
      Q => period_count_reg(10),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[8]_i_1_n_4\,
      Q => period_count_reg(11),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[12]_i_1_n_7\,
      Q => period_count_reg(12),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count_reg[8]_i_1_n_0\,
      CO(3) => \period_count_reg[12]_i_1_n_0\,
      CO(2) => \period_count_reg[12]_i_1_n_1\,
      CO(1) => \period_count_reg[12]_i_1_n_2\,
      CO(0) => \period_count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \period_count_reg[12]_i_1_n_4\,
      O(2) => \period_count_reg[12]_i_1_n_5\,
      O(1) => \period_count_reg[12]_i_1_n_6\,
      O(0) => \period_count_reg[12]_i_1_n_7\,
      S(3 downto 0) => period_count_reg(15 downto 12)
    );
\period_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[12]_i_1_n_6\,
      Q => period_count_reg(13),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[12]_i_1_n_5\,
      Q => period_count_reg(14),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[12]_i_1_n_4\,
      Q => period_count_reg(15),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[16]_i_1_n_7\,
      Q => period_count_reg(16),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count_reg[12]_i_1_n_0\,
      CO(3) => \period_count_reg[16]_i_1_n_0\,
      CO(2) => \period_count_reg[16]_i_1_n_1\,
      CO(1) => \period_count_reg[16]_i_1_n_2\,
      CO(0) => \period_count_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \period_count_reg[16]_i_1_n_4\,
      O(2) => \period_count_reg[16]_i_1_n_5\,
      O(1) => \period_count_reg[16]_i_1_n_6\,
      O(0) => \period_count_reg[16]_i_1_n_7\,
      S(3 downto 0) => period_count_reg(19 downto 16)
    );
\period_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[16]_i_1_n_6\,
      Q => period_count_reg(17),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[16]_i_1_n_5\,
      Q => period_count_reg(18),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[16]_i_1_n_4\,
      Q => period_count_reg(19),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[0]_i_2_n_6\,
      Q => period_count_reg(1),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[20]_i_1_n_7\,
      Q => period_count_reg(20),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count_reg[16]_i_1_n_0\,
      CO(3) => \period_count_reg[20]_i_1_n_0\,
      CO(2) => \period_count_reg[20]_i_1_n_1\,
      CO(1) => \period_count_reg[20]_i_1_n_2\,
      CO(0) => \period_count_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \period_count_reg[20]_i_1_n_4\,
      O(2) => \period_count_reg[20]_i_1_n_5\,
      O(1) => \period_count_reg[20]_i_1_n_6\,
      O(0) => \period_count_reg[20]_i_1_n_7\,
      S(3 downto 0) => period_count_reg(23 downto 20)
    );
\period_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[20]_i_1_n_6\,
      Q => period_count_reg(21),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[20]_i_1_n_5\,
      Q => period_count_reg(22),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[20]_i_1_n_4\,
      Q => period_count_reg(23),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[24]_i_1_n_7\,
      Q => period_count_reg(24),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count_reg[20]_i_1_n_0\,
      CO(3) => \period_count_reg[24]_i_1_n_0\,
      CO(2) => \period_count_reg[24]_i_1_n_1\,
      CO(1) => \period_count_reg[24]_i_1_n_2\,
      CO(0) => \period_count_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \period_count_reg[24]_i_1_n_4\,
      O(2) => \period_count_reg[24]_i_1_n_5\,
      O(1) => \period_count_reg[24]_i_1_n_6\,
      O(0) => \period_count_reg[24]_i_1_n_7\,
      S(3 downto 0) => period_count_reg(27 downto 24)
    );
\period_count_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[24]_i_1_n_6\,
      Q => period_count_reg(25),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[24]_i_1_n_5\,
      Q => period_count_reg(26),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[24]_i_1_n_4\,
      Q => period_count_reg(27),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[28]_i_1_n_7\,
      Q => period_count_reg(28),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count_reg[24]_i_1_n_0\,
      CO(3) => \NLW_period_count_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \period_count_reg[28]_i_1_n_1\,
      CO(1) => \period_count_reg[28]_i_1_n_2\,
      CO(0) => \period_count_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \period_count_reg[28]_i_1_n_4\,
      O(2) => \period_count_reg[28]_i_1_n_5\,
      O(1) => \period_count_reg[28]_i_1_n_6\,
      O(0) => \period_count_reg[28]_i_1_n_7\,
      S(3 downto 0) => period_count_reg(31 downto 28)
    );
\period_count_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[28]_i_1_n_6\,
      Q => period_count_reg(29),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[0]_i_2_n_5\,
      Q => period_count_reg(2),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[28]_i_1_n_5\,
      Q => period_count_reg(30),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[28]_i_1_n_4\,
      Q => period_count_reg(31),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[0]_i_2_n_4\,
      Q => period_count_reg(3),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[4]_i_1_n_7\,
      Q => period_count_reg(4),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count_reg[0]_i_2_n_0\,
      CO(3) => \period_count_reg[4]_i_1_n_0\,
      CO(2) => \period_count_reg[4]_i_1_n_1\,
      CO(1) => \period_count_reg[4]_i_1_n_2\,
      CO(0) => \period_count_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \period_count_reg[4]_i_1_n_4\,
      O(2) => \period_count_reg[4]_i_1_n_5\,
      O(1) => \period_count_reg[4]_i_1_n_6\,
      O(0) => \period_count_reg[4]_i_1_n_7\,
      S(3 downto 0) => period_count_reg(7 downto 4)
    );
\period_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[4]_i_1_n_6\,
      Q => period_count_reg(5),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[4]_i_1_n_5\,
      Q => period_count_reg(6),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[4]_i_1_n_4\,
      Q => period_count_reg(7),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[8]_i_1_n_7\,
      Q => period_count_reg(8),
      R => \period_count[0]_i_1_n_0\
    );
\period_count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \period_count_reg[4]_i_1_n_0\,
      CO(3) => \period_count_reg[8]_i_1_n_0\,
      CO(2) => \period_count_reg[8]_i_1_n_1\,
      CO(1) => \period_count_reg[8]_i_1_n_2\,
      CO(0) => \period_count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \period_count_reg[8]_i_1_n_4\,
      O(2) => \period_count_reg[8]_i_1_n_5\,
      O(1) => \period_count_reg[8]_i_1_n_6\,
      O(0) => \period_count_reg[8]_i_1_n_7\,
      S(3 downto 0) => period_count_reg(11 downto 8)
    );
\period_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => core_busy,
      D => \period_count_reg[8]_i_1_n_6\,
      Q => period_count_reg(9),
      R => \period_count[0]_i_1_n_0\
    );
pulse_count0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => pulse_count0_carry_n_0,
      CO(2) => pulse_count0_carry_n_1,
      CO(1) => pulse_count0_carry_n_2,
      CO(0) => pulse_count0_carry_n_3,
      CYINIT => '1',
      DI(3) => pulse_count0_carry_i_1_n_0,
      DI(2) => pulse_count0_carry_i_2_n_0,
      DI(1) => pulse_count0_carry_i_3_n_0,
      DI(0) => pulse_count0_carry_i_4_n_0,
      O(3 downto 0) => NLW_pulse_count0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => pulse_count0_carry_i_5_n_0,
      S(2) => pulse_count0_carry_i_6_n_0,
      S(1) => pulse_count0_carry_i_7_n_0,
      S(0) => pulse_count0_carry_i_8_n_0
    );
\pulse_count0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => pulse_count0_carry_n_0,
      CO(3) => \pulse_count0_carry__0_n_0\,
      CO(2) => \pulse_count0_carry__0_n_1\,
      CO(1) => \pulse_count0_carry__0_n_2\,
      CO(0) => \pulse_count0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \pulse_count0_carry__0_i_1_n_0\,
      DI(2) => \pulse_count0_carry__0_i_2_n_0\,
      DI(1) => \pulse_count0_carry__0_i_3_n_0\,
      DI(0) => \pulse_count0_carry__0_i_4_n_0\,
      O(3 downto 0) => \NLW_pulse_count0_carry__0_O_UNCONNECTED\(3 downto 0),
      S(3) => \pulse_count0_carry__0_i_5_n_0\,
      S(2) => \pulse_count0_carry__0_i_6_n_0\,
      S(1) => \pulse_count0_carry__0_i_7_n_0\,
      S(0) => \pulse_count0_carry__0_i_8_n_0\
    );
\pulse_count0_carry__0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(15),
      I1 => pulse_count1(15),
      I2 => pulse_count_reg(14),
      I3 => pulse_count1(14),
      O => \pulse_count0_carry__0_i_1_n_0\
    );
\pulse_count0_carry__0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(13),
      I1 => pulse_count1(13),
      I2 => pulse_count_reg(12),
      I3 => pulse_count1(12),
      O => \pulse_count0_carry__0_i_2_n_0\
    );
\pulse_count0_carry__0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(11),
      I1 => pulse_count1(11),
      I2 => pulse_count_reg(10),
      I3 => pulse_count1(10),
      O => \pulse_count0_carry__0_i_3_n_0\
    );
\pulse_count0_carry__0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(9),
      I1 => pulse_count1(9),
      I2 => pulse_count_reg(8),
      I3 => pulse_count1(8),
      O => \pulse_count0_carry__0_i_4_n_0\
    );
\pulse_count0_carry__0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(15),
      I1 => pulse_count_reg(15),
      I2 => pulse_count1(14),
      I3 => pulse_count_reg(14),
      O => \pulse_count0_carry__0_i_5_n_0\
    );
\pulse_count0_carry__0_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(13),
      I1 => pulse_count_reg(13),
      I2 => pulse_count1(12),
      I3 => pulse_count_reg(12),
      O => \pulse_count0_carry__0_i_6_n_0\
    );
\pulse_count0_carry__0_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(11),
      I1 => pulse_count_reg(11),
      I2 => pulse_count1(10),
      I3 => pulse_count_reg(10),
      O => \pulse_count0_carry__0_i_7_n_0\
    );
\pulse_count0_carry__0_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(9),
      I1 => pulse_count_reg(9),
      I2 => pulse_count1(8),
      I3 => pulse_count_reg(8),
      O => \pulse_count0_carry__0_i_8_n_0\
    );
\pulse_count0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__0_n_0\,
      CO(3) => \pulse_count0_carry__1_n_0\,
      CO(2) => \pulse_count0_carry__1_n_1\,
      CO(1) => \pulse_count0_carry__1_n_2\,
      CO(0) => \pulse_count0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \pulse_count0_carry__1_i_1_n_0\,
      DI(2) => \pulse_count0_carry__1_i_2_n_0\,
      DI(1) => \pulse_count0_carry__1_i_3_n_0\,
      DI(0) => \pulse_count0_carry__1_i_4_n_0\,
      O(3 downto 0) => \NLW_pulse_count0_carry__1_O_UNCONNECTED\(3 downto 0),
      S(3) => \pulse_count0_carry__1_i_5_n_0\,
      S(2) => \pulse_count0_carry__1_i_6_n_0\,
      S(1) => \pulse_count0_carry__1_i_7_n_0\,
      S(0) => \pulse_count0_carry__1_i_8_n_0\
    );
\pulse_count0_carry__1_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(23),
      I1 => pulse_count1(23),
      I2 => pulse_count_reg(22),
      I3 => pulse_count1(22),
      O => \pulse_count0_carry__1_i_1_n_0\
    );
\pulse_count0_carry__1_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(21),
      I1 => pulse_count1(21),
      I2 => pulse_count_reg(20),
      I3 => pulse_count1(20),
      O => \pulse_count0_carry__1_i_2_n_0\
    );
\pulse_count0_carry__1_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(19),
      I1 => pulse_count1(19),
      I2 => pulse_count_reg(18),
      I3 => pulse_count1(18),
      O => \pulse_count0_carry__1_i_3_n_0\
    );
\pulse_count0_carry__1_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(17),
      I1 => pulse_count1(17),
      I2 => pulse_count_reg(16),
      I3 => pulse_count1(16),
      O => \pulse_count0_carry__1_i_4_n_0\
    );
\pulse_count0_carry__1_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(23),
      I1 => pulse_count_reg(23),
      I2 => pulse_count1(22),
      I3 => pulse_count_reg(22),
      O => \pulse_count0_carry__1_i_5_n_0\
    );
\pulse_count0_carry__1_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(21),
      I1 => pulse_count_reg(21),
      I2 => pulse_count1(20),
      I3 => pulse_count_reg(20),
      O => \pulse_count0_carry__1_i_6_n_0\
    );
\pulse_count0_carry__1_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(19),
      I1 => pulse_count_reg(19),
      I2 => pulse_count1(18),
      I3 => pulse_count_reg(18),
      O => \pulse_count0_carry__1_i_7_n_0\
    );
\pulse_count0_carry__1_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(17),
      I1 => pulse_count_reg(17),
      I2 => pulse_count1(16),
      I3 => pulse_count_reg(16),
      O => \pulse_count0_carry__1_i_8_n_0\
    );
\pulse_count0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count0_carry__1_n_0\,
      CO(3) => \pulse_count0_carry__2_n_0\,
      CO(2) => \pulse_count0_carry__2_n_1\,
      CO(1) => \pulse_count0_carry__2_n_2\,
      CO(0) => \pulse_count0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \pulse_count0_carry__2_i_1_n_0\,
      DI(2) => \pulse_count0_carry__2_i_2_n_0\,
      DI(1) => \pulse_count0_carry__2_i_3_n_0\,
      DI(0) => \pulse_count0_carry__2_i_4_n_0\,
      O(3 downto 0) => \NLW_pulse_count0_carry__2_O_UNCONNECTED\(3 downto 0),
      S(3) => \pulse_count0_carry__2_i_5_n_0\,
      S(2) => \pulse_count0_carry__2_i_6_n_0\,
      S(1) => \pulse_count0_carry__2_i_7_n_0\,
      S(0) => \pulse_count0_carry__2_i_8_n_0\
    );
\pulse_count0_carry__2_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(31),
      I1 => pulse_count1(31),
      I2 => pulse_count_reg(30),
      I3 => pulse_count1(30),
      O => \pulse_count0_carry__2_i_1_n_0\
    );
\pulse_count0_carry__2_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(29),
      I1 => pulse_count1(29),
      I2 => pulse_count_reg(28),
      I3 => pulse_count1(28),
      O => \pulse_count0_carry__2_i_2_n_0\
    );
\pulse_count0_carry__2_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(27),
      I1 => pulse_count1(27),
      I2 => pulse_count_reg(26),
      I3 => pulse_count1(26),
      O => \pulse_count0_carry__2_i_3_n_0\
    );
\pulse_count0_carry__2_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(25),
      I1 => pulse_count1(25),
      I2 => pulse_count_reg(24),
      I3 => pulse_count1(24),
      O => \pulse_count0_carry__2_i_4_n_0\
    );
\pulse_count0_carry__2_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(31),
      I1 => pulse_count_reg(31),
      I2 => pulse_count1(30),
      I3 => pulse_count_reg(30),
      O => \pulse_count0_carry__2_i_5_n_0\
    );
\pulse_count0_carry__2_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(29),
      I1 => pulse_count_reg(29),
      I2 => pulse_count1(28),
      I3 => pulse_count_reg(28),
      O => \pulse_count0_carry__2_i_6_n_0\
    );
\pulse_count0_carry__2_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(27),
      I1 => pulse_count_reg(27),
      I2 => pulse_count1(26),
      I3 => pulse_count_reg(26),
      O => \pulse_count0_carry__2_i_7_n_0\
    );
\pulse_count0_carry__2_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(25),
      I1 => pulse_count_reg(25),
      I2 => pulse_count1(24),
      I3 => pulse_count_reg(24),
      O => \pulse_count0_carry__2_i_8_n_0\
    );
pulse_count0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(7),
      I1 => pulse_count1(7),
      I2 => pulse_count_reg(6),
      I3 => pulse_count1(6),
      O => pulse_count0_carry_i_1_n_0
    );
pulse_count0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(5),
      I1 => pulse_count1(5),
      I2 => pulse_count_reg(4),
      I3 => pulse_count1(4),
      O => pulse_count0_carry_i_2_n_0
    );
pulse_count0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => pulse_count_reg(3),
      I1 => pulse_count1(3),
      I2 => pulse_count_reg(2),
      I3 => pulse_count1(2),
      O => pulse_count0_carry_i_3_n_0
    );
pulse_count0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B222"
    )
        port map (
      I0 => pulse_count_reg(1),
      I1 => pulse_count1(1),
      I2 => pulse_count_reg(0),
      I3 => active_pw_ticks(0),
      O => pulse_count0_carry_i_4_n_0
    );
pulse_count0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(7),
      I1 => pulse_count_reg(7),
      I2 => pulse_count1(6),
      I3 => pulse_count_reg(6),
      O => pulse_count0_carry_i_5_n_0
    );
pulse_count0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(5),
      I1 => pulse_count_reg(5),
      I2 => pulse_count1(4),
      I3 => pulse_count_reg(4),
      O => pulse_count0_carry_i_6_n_0
    );
pulse_count0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => pulse_count1(3),
      I1 => pulse_count_reg(3),
      I2 => pulse_count1(2),
      I3 => pulse_count_reg(2),
      O => pulse_count0_carry_i_7_n_0
    );
pulse_count0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6006"
    )
        port map (
      I0 => active_pw_ticks(0),
      I1 => pulse_count_reg(0),
      I2 => pulse_count1(1),
      I3 => pulse_count_reg(1),
      O => pulse_count0_carry_i_8_n_0
    );
pulse_count1_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => pulse_count1_carry_n_0,
      CO(2) => pulse_count1_carry_n_1,
      CO(1) => pulse_count1_carry_n_2,
      CO(0) => pulse_count1_carry_n_3,
      CYINIT => active_pw_ticks(0),
      DI(3 downto 0) => active_pw_ticks(4 downto 1),
      O(3 downto 0) => pulse_count1(4 downto 1),
      S(3) => pulse_count1_carry_i_1_n_0,
      S(2) => pulse_count1_carry_i_2_n_0,
      S(1) => pulse_count1_carry_i_3_n_0,
      S(0) => pulse_count1_carry_i_4_n_0
    );
\pulse_count1_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => pulse_count1_carry_n_0,
      CO(3) => \pulse_count1_carry__0_n_0\,
      CO(2) => \pulse_count1_carry__0_n_1\,
      CO(1) => \pulse_count1_carry__0_n_2\,
      CO(0) => \pulse_count1_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pw_ticks(8 downto 5),
      O(3 downto 0) => pulse_count1(8 downto 5),
      S(3) => \pulse_count1_carry__0_i_1_n_0\,
      S(2) => \pulse_count1_carry__0_i_2_n_0\,
      S(1) => \pulse_count1_carry__0_i_3_n_0\,
      S(0) => \pulse_count1_carry__0_i_4_n_0\
    );
\pulse_count1_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(8),
      O => \pulse_count1_carry__0_i_1_n_0\
    );
\pulse_count1_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(7),
      O => \pulse_count1_carry__0_i_2_n_0\
    );
\pulse_count1_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(6),
      O => \pulse_count1_carry__0_i_3_n_0\
    );
\pulse_count1_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(5),
      O => \pulse_count1_carry__0_i_4_n_0\
    );
\pulse_count1_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count1_carry__0_n_0\,
      CO(3) => \pulse_count1_carry__1_n_0\,
      CO(2) => \pulse_count1_carry__1_n_1\,
      CO(1) => \pulse_count1_carry__1_n_2\,
      CO(0) => \pulse_count1_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pw_ticks(12 downto 9),
      O(3 downto 0) => pulse_count1(12 downto 9),
      S(3) => \pulse_count1_carry__1_i_1_n_0\,
      S(2) => \pulse_count1_carry__1_i_2_n_0\,
      S(1) => \pulse_count1_carry__1_i_3_n_0\,
      S(0) => \pulse_count1_carry__1_i_4_n_0\
    );
\pulse_count1_carry__1_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(12),
      O => \pulse_count1_carry__1_i_1_n_0\
    );
\pulse_count1_carry__1_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(11),
      O => \pulse_count1_carry__1_i_2_n_0\
    );
\pulse_count1_carry__1_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(10),
      O => \pulse_count1_carry__1_i_3_n_0\
    );
\pulse_count1_carry__1_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(9),
      O => \pulse_count1_carry__1_i_4_n_0\
    );
\pulse_count1_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count1_carry__1_n_0\,
      CO(3) => \pulse_count1_carry__2_n_0\,
      CO(2) => \pulse_count1_carry__2_n_1\,
      CO(1) => \pulse_count1_carry__2_n_2\,
      CO(0) => \pulse_count1_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pw_ticks(16 downto 13),
      O(3 downto 0) => pulse_count1(16 downto 13),
      S(3) => \pulse_count1_carry__2_i_1_n_0\,
      S(2) => \pulse_count1_carry__2_i_2_n_0\,
      S(1) => \pulse_count1_carry__2_i_3_n_0\,
      S(0) => \pulse_count1_carry__2_i_4_n_0\
    );
\pulse_count1_carry__2_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(16),
      O => \pulse_count1_carry__2_i_1_n_0\
    );
\pulse_count1_carry__2_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(15),
      O => \pulse_count1_carry__2_i_2_n_0\
    );
\pulse_count1_carry__2_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(14),
      O => \pulse_count1_carry__2_i_3_n_0\
    );
\pulse_count1_carry__2_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(13),
      O => \pulse_count1_carry__2_i_4_n_0\
    );
\pulse_count1_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count1_carry__2_n_0\,
      CO(3) => \pulse_count1_carry__3_n_0\,
      CO(2) => \pulse_count1_carry__3_n_1\,
      CO(1) => \pulse_count1_carry__3_n_2\,
      CO(0) => \pulse_count1_carry__3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pw_ticks(20 downto 17),
      O(3 downto 0) => pulse_count1(20 downto 17),
      S(3) => \pulse_count1_carry__3_i_1_n_0\,
      S(2) => \pulse_count1_carry__3_i_2_n_0\,
      S(1) => \pulse_count1_carry__3_i_3_n_0\,
      S(0) => \pulse_count1_carry__3_i_4_n_0\
    );
\pulse_count1_carry__3_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(20),
      O => \pulse_count1_carry__3_i_1_n_0\
    );
\pulse_count1_carry__3_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(19),
      O => \pulse_count1_carry__3_i_2_n_0\
    );
\pulse_count1_carry__3_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(18),
      O => \pulse_count1_carry__3_i_3_n_0\
    );
\pulse_count1_carry__3_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(17),
      O => \pulse_count1_carry__3_i_4_n_0\
    );
\pulse_count1_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count1_carry__3_n_0\,
      CO(3) => \pulse_count1_carry__4_n_0\,
      CO(2) => \pulse_count1_carry__4_n_1\,
      CO(1) => \pulse_count1_carry__4_n_2\,
      CO(0) => \pulse_count1_carry__4_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pw_ticks(24 downto 21),
      O(3 downto 0) => pulse_count1(24 downto 21),
      S(3) => \pulse_count1_carry__4_i_1_n_0\,
      S(2) => \pulse_count1_carry__4_i_2_n_0\,
      S(1) => \pulse_count1_carry__4_i_3_n_0\,
      S(0) => \pulse_count1_carry__4_i_4_n_0\
    );
\pulse_count1_carry__4_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(24),
      O => \pulse_count1_carry__4_i_1_n_0\
    );
\pulse_count1_carry__4_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(23),
      O => \pulse_count1_carry__4_i_2_n_0\
    );
\pulse_count1_carry__4_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(22),
      O => \pulse_count1_carry__4_i_3_n_0\
    );
\pulse_count1_carry__4_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(21),
      O => \pulse_count1_carry__4_i_4_n_0\
    );
\pulse_count1_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count1_carry__4_n_0\,
      CO(3) => \pulse_count1_carry__5_n_0\,
      CO(2) => \pulse_count1_carry__5_n_1\,
      CO(1) => \pulse_count1_carry__5_n_2\,
      CO(0) => \pulse_count1_carry__5_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => active_pw_ticks(28 downto 25),
      O(3 downto 0) => pulse_count1(28 downto 25),
      S(3) => \pulse_count1_carry__5_i_1_n_0\,
      S(2) => \pulse_count1_carry__5_i_2_n_0\,
      S(1) => \pulse_count1_carry__5_i_3_n_0\,
      S(0) => \pulse_count1_carry__5_i_4_n_0\
    );
\pulse_count1_carry__5_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(28),
      O => \pulse_count1_carry__5_i_1_n_0\
    );
\pulse_count1_carry__5_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(27),
      O => \pulse_count1_carry__5_i_2_n_0\
    );
\pulse_count1_carry__5_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(26),
      O => \pulse_count1_carry__5_i_3_n_0\
    );
\pulse_count1_carry__5_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(25),
      O => \pulse_count1_carry__5_i_4_n_0\
    );
\pulse_count1_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count1_carry__5_n_0\,
      CO(3 downto 2) => \NLW_pulse_count1_carry__6_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \pulse_count1_carry__6_n_2\,
      CO(0) => \pulse_count1_carry__6_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => active_pw_ticks(30 downto 29),
      O(3) => \NLW_pulse_count1_carry__6_O_UNCONNECTED\(3),
      O(2 downto 0) => pulse_count1(31 downto 29),
      S(3) => '0',
      S(2) => \pulse_count1_carry__6_i_1_n_0\,
      S(1) => \pulse_count1_carry__6_i_2_n_0\,
      S(0) => \pulse_count1_carry__6_i_3_n_0\
    );
\pulse_count1_carry__6_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(31),
      O => \pulse_count1_carry__6_i_1_n_0\
    );
\pulse_count1_carry__6_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(30),
      O => \pulse_count1_carry__6_i_2_n_0\
    );
\pulse_count1_carry__6_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(29),
      O => \pulse_count1_carry__6_i_3_n_0\
    );
pulse_count1_carry_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(4),
      O => pulse_count1_carry_i_1_n_0
    );
pulse_count1_carry_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(3),
      O => pulse_count1_carry_i_2_n_0
    );
pulse_count1_carry_i_3: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(2),
      O => pulse_count1_carry_i_3_n_0
    );
pulse_count1_carry_i_4: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => active_pw_ticks(1),
      O => pulse_count1_carry_i_4_n_0
    );
\pulse_count[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FDF5FDF5FFF5F5F5"
    )
        port map (
      I0 => \active_pri_ticks[31]_i_2_n_0\,
      I1 => \pulse_count0_carry__2_n_0\,
      I2 => tx_gate_i_5_n_0,
      I3 => core_busy,
      I4 => period_count0,
      I5 => \^tx_gate_reg_0\,
      O => \pulse_count[0]_i_1_n_0\
    );
\pulse_count[0]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_busy,
      I1 => \^tx_gate_reg_0\,
      O => pulse_count
    );
\pulse_count[0]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_count_reg(0),
      O => \pulse_count[0]_i_4_n_0\
    );
\pulse_count_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[0]_i_3_n_7\,
      Q => pulse_count_reg(0),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[0]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \pulse_count_reg[0]_i_3_n_0\,
      CO(2) => \pulse_count_reg[0]_i_3_n_1\,
      CO(1) => \pulse_count_reg[0]_i_3_n_2\,
      CO(0) => \pulse_count_reg[0]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \pulse_count_reg[0]_i_3_n_4\,
      O(2) => \pulse_count_reg[0]_i_3_n_5\,
      O(1) => \pulse_count_reg[0]_i_3_n_6\,
      O(0) => \pulse_count_reg[0]_i_3_n_7\,
      S(3 downto 1) => pulse_count_reg(3 downto 1),
      S(0) => \pulse_count[0]_i_4_n_0\
    );
\pulse_count_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[8]_i_1_n_5\,
      Q => pulse_count_reg(10),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[8]_i_1_n_4\,
      Q => pulse_count_reg(11),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[12]_i_1_n_7\,
      Q => pulse_count_reg(12),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg[8]_i_1_n_0\,
      CO(3) => \pulse_count_reg[12]_i_1_n_0\,
      CO(2) => \pulse_count_reg[12]_i_1_n_1\,
      CO(1) => \pulse_count_reg[12]_i_1_n_2\,
      CO(0) => \pulse_count_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg[12]_i_1_n_4\,
      O(2) => \pulse_count_reg[12]_i_1_n_5\,
      O(1) => \pulse_count_reg[12]_i_1_n_6\,
      O(0) => \pulse_count_reg[12]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg(15 downto 12)
    );
\pulse_count_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[12]_i_1_n_6\,
      Q => pulse_count_reg(13),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[12]_i_1_n_5\,
      Q => pulse_count_reg(14),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[12]_i_1_n_4\,
      Q => pulse_count_reg(15),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[16]_i_1_n_7\,
      Q => pulse_count_reg(16),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg[12]_i_1_n_0\,
      CO(3) => \pulse_count_reg[16]_i_1_n_0\,
      CO(2) => \pulse_count_reg[16]_i_1_n_1\,
      CO(1) => \pulse_count_reg[16]_i_1_n_2\,
      CO(0) => \pulse_count_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg[16]_i_1_n_4\,
      O(2) => \pulse_count_reg[16]_i_1_n_5\,
      O(1) => \pulse_count_reg[16]_i_1_n_6\,
      O(0) => \pulse_count_reg[16]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg(19 downto 16)
    );
\pulse_count_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[16]_i_1_n_6\,
      Q => pulse_count_reg(17),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[16]_i_1_n_5\,
      Q => pulse_count_reg(18),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[16]_i_1_n_4\,
      Q => pulse_count_reg(19),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[0]_i_3_n_6\,
      Q => pulse_count_reg(1),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[20]_i_1_n_7\,
      Q => pulse_count_reg(20),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg[16]_i_1_n_0\,
      CO(3) => \pulse_count_reg[20]_i_1_n_0\,
      CO(2) => \pulse_count_reg[20]_i_1_n_1\,
      CO(1) => \pulse_count_reg[20]_i_1_n_2\,
      CO(0) => \pulse_count_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg[20]_i_1_n_4\,
      O(2) => \pulse_count_reg[20]_i_1_n_5\,
      O(1) => \pulse_count_reg[20]_i_1_n_6\,
      O(0) => \pulse_count_reg[20]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg(23 downto 20)
    );
\pulse_count_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[20]_i_1_n_6\,
      Q => pulse_count_reg(21),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[20]_i_1_n_5\,
      Q => pulse_count_reg(22),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[20]_i_1_n_4\,
      Q => pulse_count_reg(23),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[24]_i_1_n_7\,
      Q => pulse_count_reg(24),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg[20]_i_1_n_0\,
      CO(3) => \pulse_count_reg[24]_i_1_n_0\,
      CO(2) => \pulse_count_reg[24]_i_1_n_1\,
      CO(1) => \pulse_count_reg[24]_i_1_n_2\,
      CO(0) => \pulse_count_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg[24]_i_1_n_4\,
      O(2) => \pulse_count_reg[24]_i_1_n_5\,
      O(1) => \pulse_count_reg[24]_i_1_n_6\,
      O(0) => \pulse_count_reg[24]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg(27 downto 24)
    );
\pulse_count_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[24]_i_1_n_6\,
      Q => pulse_count_reg(25),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[24]_i_1_n_5\,
      Q => pulse_count_reg(26),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[24]_i_1_n_4\,
      Q => pulse_count_reg(27),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[28]_i_1_n_7\,
      Q => pulse_count_reg(28),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg[24]_i_1_n_0\,
      CO(3) => \NLW_pulse_count_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \pulse_count_reg[28]_i_1_n_1\,
      CO(1) => \pulse_count_reg[28]_i_1_n_2\,
      CO(0) => \pulse_count_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg[28]_i_1_n_4\,
      O(2) => \pulse_count_reg[28]_i_1_n_5\,
      O(1) => \pulse_count_reg[28]_i_1_n_6\,
      O(0) => \pulse_count_reg[28]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg(31 downto 28)
    );
\pulse_count_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[28]_i_1_n_6\,
      Q => pulse_count_reg(29),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[0]_i_3_n_5\,
      Q => pulse_count_reg(2),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[28]_i_1_n_5\,
      Q => pulse_count_reg(30),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[28]_i_1_n_4\,
      Q => pulse_count_reg(31),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[0]_i_3_n_4\,
      Q => pulse_count_reg(3),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[4]_i_1_n_7\,
      Q => pulse_count_reg(4),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg[0]_i_3_n_0\,
      CO(3) => \pulse_count_reg[4]_i_1_n_0\,
      CO(2) => \pulse_count_reg[4]_i_1_n_1\,
      CO(1) => \pulse_count_reg[4]_i_1_n_2\,
      CO(0) => \pulse_count_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg[4]_i_1_n_4\,
      O(2) => \pulse_count_reg[4]_i_1_n_5\,
      O(1) => \pulse_count_reg[4]_i_1_n_6\,
      O(0) => \pulse_count_reg[4]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg(7 downto 4)
    );
\pulse_count_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[4]_i_1_n_6\,
      Q => pulse_count_reg(5),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[4]_i_1_n_5\,
      Q => pulse_count_reg(6),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[4]_i_1_n_4\,
      Q => pulse_count_reg(7),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[8]_i_1_n_7\,
      Q => pulse_count_reg(8),
      R => \pulse_count[0]_i_1_n_0\
    );
\pulse_count_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg[4]_i_1_n_0\,
      CO(3) => \pulse_count_reg[8]_i_1_n_0\,
      CO(2) => \pulse_count_reg[8]_i_1_n_1\,
      CO(1) => \pulse_count_reg[8]_i_1_n_2\,
      CO(0) => \pulse_count_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg[8]_i_1_n_4\,
      O(2) => \pulse_count_reg[8]_i_1_n_5\,
      O(1) => \pulse_count_reg[8]_i_1_n_6\,
      O(0) => \pulse_count_reg[8]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg(11 downto 8)
    );
\pulse_count_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_count,
      D => \pulse_count_reg[8]_i_1_n_6\,
      Q => pulse_count_reg(9),
      R => \pulse_count[0]_i_1_n_0\
    );
pulse_start_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000D500"
    )
        port map (
      I0 => \active_pri_ticks[31]_i_2_n_0\,
      I1 => period_count0,
      I2 => core_busy,
      I3 => s_axi_aresetn,
      I4 => busy_reg_0,
      O => pulse_start_i_1_n_0
    );
pulse_start_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => pulse_start_i_1_n_0,
      Q => pulse_start,
      R => '0'
    );
\s_axi_rdata[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFC840"
    )
        port map (
      I0 => s_axi_araddr(3),
      I1 => \s_axi_rdata[2]_i_2_n_0\,
      I2 => Q(0),
      I3 => core_busy,
      I4 => \s_axi_rdata[0]_i_2_n_0\,
      O => D(0)
    );
\s_axi_rdata[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(0),
      I1 => s_axi_araddr_0_sn_1,
      I2 => pulse_count_reg_reg(0),
      I3 => s_axi_araddr_3_sn_1,
      O => \s_axi_rdata[0]_i_2_n_0\
    );
\s_axi_rdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFC840"
    )
        port map (
      I0 => s_axi_araddr(3),
      I1 => \s_axi_rdata[2]_i_2_n_0\,
      I2 => Q(1),
      I3 => data2(1),
      I4 => \s_axi_rdata[1]_i_2_n_0\,
      O => D(1)
    );
\s_axi_rdata[1]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(1),
      I1 => s_axi_araddr_0_sn_1,
      I2 => pulse_count_reg_reg(1),
      I3 => s_axi_araddr_3_sn_1,
      O => \s_axi_rdata[1]_i_2_n_0\
    );
\s_axi_rdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFC840"
    )
        port map (
      I0 => s_axi_araddr(3),
      I1 => \s_axi_rdata[2]_i_2_n_0\,
      I2 => Q(2),
      I3 => \^tx_gate_reg_0\,
      I4 => \s_axi_rdata[2]_i_3_n_0\,
      O => D(2)
    );
\s_axi_rdata[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => s_axi_araddr(0),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(5),
      I3 => s_axi_araddr(4),
      I4 => s_axi_araddr(2),
      O => \s_axi_rdata[2]_i_2_n_0\
    );
\s_axi_rdata[2]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \active_pri_ticks_reg[31]_0\(2),
      I1 => s_axi_araddr_0_sn_1,
      I2 => pulse_count_reg_reg(2),
      I3 => s_axi_araddr_3_sn_1,
      O => \s_axi_rdata[2]_i_3_n_0\
    );
\s_axi_rdata[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000010"
    )
        port map (
      I0 => s_axi_araddr(3),
      I1 => s_axi_araddr(2),
      I2 => s_axi_araddr(4),
      I3 => s_axi_araddr(5),
      I4 => s_axi_araddr(1),
      I5 => s_axi_araddr(0),
      O => s_axi_araddr_3_sn_1
    );
\s_axi_rdata[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000100000000"
    )
        port map (
      I0 => s_axi_araddr(0),
      I1 => s_axi_araddr(1),
      I2 => s_axi_araddr(5),
      I3 => s_axi_araddr(4),
      I4 => s_axi_araddr(2),
      I5 => s_axi_araddr(3),
      O => s_axi_araddr_0_sn_1
    );
tx_gate_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000EEEE222E"
    )
        port map (
      I0 => \^tx_gate_reg_0\,
      I1 => tx_gate_i_2_n_0,
      I2 => tx_gate_i_3_n_0,
      I3 => core_busy,
      I4 => tx_gate_i_4_n_0,
      I5 => tx_gate_i_5_n_0,
      O => tx_gate_i_1_n_0
    );
tx_gate_i_10: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => Q(28),
      I1 => Q(29),
      I2 => Q(31),
      I3 => Q(30),
      O => tx_gate_i_10_n_0
    );
tx_gate_i_11: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => Q(16),
      I1 => Q(17),
      I2 => Q(18),
      I3 => Q(19),
      O => tx_gate_i_11_n_0
    );
tx_gate_i_12: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => Q(20),
      I1 => Q(21),
      I2 => Q(22),
      I3 => Q(23),
      O => tx_gate_i_12_n_0
    );
tx_gate_i_13: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => Q(13),
      I1 => Q(12),
      I2 => Q(11),
      I3 => Q(10),
      I4 => Q(0),
      I5 => Q(1),
      O => tx_gate_i_13_n_0
    );
tx_gate_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FCCCAAAA"
    )
        port map (
      I0 => busy_reg_1,
      I1 => period_count0,
      I2 => \pulse_count0_carry__2_n_0\,
      I3 => \^tx_gate_reg_0\,
      I4 => core_busy,
      O => tx_gate_i_2_n_0
    );
tx_gate_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5557"
    )
        port map (
      I0 => config_valid0,
      I1 => tx_gate_i_6_n_0,
      I2 => tx_gate_i_7_n_0,
      I3 => tx_gate_i_8_n_0,
      O => tx_gate_i_3_n_0
    );
tx_gate_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7000"
    )
        port map (
      I0 => \^tx_gate_reg_0\,
      I1 => \pulse_count0_carry__2_n_0\,
      I2 => core_busy,
      I3 => period_count0,
      O => tx_gate_i_4_n_0
    );
tx_gate_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => busy_reg_0,
      I1 => s_axi_aresetn,
      O => tx_gate_i_5_n_0
    );
tx_gate_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => Q(6),
      I1 => Q(7),
      I2 => Q(8),
      I3 => Q(9),
      O => tx_gate_i_6_n_0
    );
tx_gate_i_7: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => Q(14),
      I1 => Q(15),
      I2 => tx_gate_i_9_n_0,
      I3 => tx_gate_i_10_n_0,
      I4 => tx_gate_i_11_n_0,
      I5 => tx_gate_i_12_n_0,
      O => tx_gate_i_7_n_0
    );
tx_gate_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => tx_gate_i_13_n_0,
      I1 => Q(5),
      I2 => Q(4),
      I3 => Q(3),
      I4 => Q(2),
      O => tx_gate_i_8_n_0
    );
tx_gate_i_9: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => Q(24),
      I1 => Q(25),
      I2 => Q(26),
      I3 => Q(27),
      O => tx_gate_i_9_n_0
    );
tx_gate_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => tx_gate_i_1_n_0,
      Q => \^tx_gate_reg_0\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity radar_system_radar_axi_pulse_0_0_radar_axi_pulse is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    tx_gate : out STD_LOGIC;
    rx_packet_led : out STD_LOGIC;
    result_led : out STD_LOGIC;
    reply_queued_led : out STD_LOGIC
  );
  attribute COUNTER_WIDTH : integer;
  attribute COUNTER_WIDTH of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is 32;
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "radar_axi_pulse";
  attribute REG_CONTROL : string;
  attribute REG_CONTROL of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b000000";
  attribute REG_PRI_TICKS : string;
  attribute REG_PRI_TICKS of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b001000";
  attribute REG_PULSE_COUNT : string;
  attribute REG_PULSE_COUNT of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b010000";
  attribute REG_PW_TICKS : string;
  attribute REG_PW_TICKS of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b000100";
  attribute REG_REPLY_EVENT : string;
  attribute REG_REPLY_EVENT of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b011100";
  attribute REG_RESULT_EVENT : string;
  attribute REG_RESULT_EVENT of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b010100";
  attribute REG_RX_EVENT : string;
  attribute REG_RX_EVENT of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b011000";
  attribute REG_STATUS : string;
  attribute REG_STATUS of radar_system_radar_axi_pulse_0_0_radar_axi_pulse : entity is "6'b001100";
end radar_system_radar_axi_pulse_0_0_radar_axi_pulse;

architecture STRUCTURE of radar_system_radar_axi_pulse_0_0_radar_axi_pulse is
  signal \<const0>\ : STD_LOGIC;
  signal aw_handshake : STD_LOGIC;
  signal aw_hold_valid : STD_LOGIC;
  signal aw_hold_valid_i_1_n_0 : STD_LOGIC;
  signal awaddr_hold : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal bresp_error_i_2_n_0 : STD_LOGIC;
  signal bresp_error_i_6_n_0 : STD_LOGIC;
  signal clear : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 7 );
  signal \p_1_in__0\ : STD_LOGIC;
  signal p_6_in : STD_LOGIC;
  signal pri_ticks_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \pri_ticks_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \pri_ticks_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \pri_ticks_reg[31]_i_1_n_0\ : STD_LOGIC;
  signal \pri_ticks_reg[31]_i_2_n_0\ : STD_LOGIC;
  signal \pri_ticks_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal pulse_core_n_3 : STD_LOGIC;
  signal pulse_core_n_4 : STD_LOGIC;
  signal pulse_core_n_5 : STD_LOGIC;
  signal pulse_core_n_6 : STD_LOGIC;
  signal pulse_core_n_7 : STD_LOGIC;
  signal \pulse_count_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal pulse_count_reg_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \pulse_count_reg_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \pulse_count_reg_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal pulse_start : STD_LOGIC;
  signal pw_ticks_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal pw_ticks_reg1 : STD_LOGIC;
  signal \pw_ticks_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[10]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[14]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[18]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[21]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[22]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[23]_i_2_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[25]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[26]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[29]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[30]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[31]_i_2_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[31]_i_3_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[31]_i_4_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[7]_i_3_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \pw_ticks_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal reply_indicator_n_1 : STD_LOGIC;
  signal rresp_error_i_1_n_0 : STD_LOGIC;
  signal rx_packet_indicator_n_1 : STD_LOGIC;
  signal rx_packet_indicator_n_2 : STD_LOGIC;
  signal rx_packet_indicator_n_3 : STD_LOGIC;
  signal rx_packet_indicator_n_4 : STD_LOGIC;
  signal \^s_axi_bresp\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal s_axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \s_axi_rdata[10]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[11]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[12]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[13]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[14]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[15]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[16]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[17]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[18]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[19]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[20]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[21]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[22]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[23]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[24]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[25]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[26]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[27]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[28]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[29]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[30]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_5_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[8]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[9]_i_1_n_0\ : STD_LOGIC;
  signal \^s_axi_rresp\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \^s_axi_rvalid\ : STD_LOGIC;
  signal s_axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal start_request_i_1_n_0 : STD_LOGIC;
  signal start_request_reg_n_0 : STD_LOGIC;
  signal stop_request : STD_LOGIC;
  signal stop_request_i_1_n_0 : STD_LOGIC;
  signal stop_request_i_2_n_0 : STD_LOGIC;
  signal stop_request_i_3_n_0 : STD_LOGIC;
  signal stop_request_reg_n_0 : STD_LOGIC;
  signal w_handshake : STD_LOGIC;
  signal w_hold_valid_i_1_n_0 : STD_LOGIC;
  signal w_hold_valid_reg_n_0 : STD_LOGIC;
  signal wdata_hold : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal wstrb_hold : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \NLW_pulse_count_reg_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of bresp_error_i_2 : label is "soft_lutpair17";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of bresp_error_reg : label is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute SOFT_HLUTNM of \pri_ticks_reg[31]_i_2\ : label is "soft_lutpair15";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[0]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \pulse_count_reg_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of \pw_ticks_reg[0]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \pw_ticks_reg[10]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \pw_ticks_reg[11]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \pw_ticks_reg[12]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \pw_ticks_reg[13]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \pw_ticks_reg[14]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \pw_ticks_reg[15]_i_2\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \pw_ticks_reg[16]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \pw_ticks_reg[17]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \pw_ticks_reg[18]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \pw_ticks_reg[19]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \pw_ticks_reg[1]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \pw_ticks_reg[20]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \pw_ticks_reg[21]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \pw_ticks_reg[22]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \pw_ticks_reg[23]_i_2\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \pw_ticks_reg[24]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \pw_ticks_reg[25]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \pw_ticks_reg[26]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \pw_ticks_reg[27]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \pw_ticks_reg[28]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \pw_ticks_reg[29]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \pw_ticks_reg[2]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \pw_ticks_reg[30]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \pw_ticks_reg[31]_i_2\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \pw_ticks_reg[31]_i_3\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \pw_ticks_reg[31]_i_4\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \pw_ticks_reg[3]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \pw_ticks_reg[4]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \pw_ticks_reg[5]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \pw_ticks_reg[6]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \pw_ticks_reg[7]_i_2\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \pw_ticks_reg[7]_i_3\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \pw_ticks_reg[8]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \pw_ticks_reg[9]_i_1\ : label is "soft_lutpair31";
  attribute X_INTERFACE_INFO of rresp_error_reg : label is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute SOFT_HLUTNM of s_axi_arready_INST_0 : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of s_axi_awready_INST_0 : label is "soft_lutpair18";
  attribute X_INTERFACE_INFO of s_axi_bvalid_reg : label is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[0]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[10]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[11]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[12]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[13]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[14]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[15]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[16]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[17]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[18]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[19]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[1]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[20]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[21]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[22]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[23]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[24]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[25]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[26]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[27]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[28]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[29]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[2]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[30]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[31]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[3]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[4]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[5]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[6]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[7]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[8]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of \s_axi_rdata_reg[9]\ : label is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute SOFT_HLUTNM of s_axi_rvalid_i_1 : label is "soft_lutpair36";
  attribute X_INTERFACE_INFO of s_axi_rvalid_reg : label is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute SOFT_HLUTNM of s_axi_wready_INST_0 : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of stop_request_i_3 : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of stop_request_i_4 : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of stop_request_i_5 : label is "soft_lutpair17";
  attribute X_INTERFACE_INFO of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s_axi_aclk : signal is "ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET S_AXI_ARESETN";
  attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "POLARITY ACTIVE_LOW";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S_AXI WSTRB";
begin
  s_axi_bresp(1) <= \^s_axi_bresp\(1);
  s_axi_bresp(0) <= \<const0>\;
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_rresp(1) <= \^s_axi_rresp\(1);
  s_axi_rresp(0) <= \<const0>\;
  s_axi_rvalid <= \^s_axi_rvalid\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
aw_hold_valid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"888A0002888A0000"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => \^s_axi_bvalid\,
      I2 => s_axi_wvalid,
      I3 => w_hold_valid_reg_n_0,
      I4 => aw_hold_valid,
      I5 => s_axi_awvalid,
      O => aw_hold_valid_i_1_n_0
    );
aw_hold_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => aw_hold_valid_i_1_n_0,
      Q => aw_hold_valid,
      R => '0'
    );
\awaddr_hold[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^s_axi_bvalid\,
      I1 => s_axi_awvalid,
      I2 => aw_hold_valid,
      O => aw_handshake
    );
\awaddr_hold_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => aw_handshake,
      D => s_axi_awaddr(0),
      Q => awaddr_hold(0),
      R => clear
    );
\awaddr_hold_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => aw_handshake,
      D => s_axi_awaddr(1),
      Q => awaddr_hold(1),
      R => clear
    );
\awaddr_hold_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => aw_handshake,
      D => s_axi_awaddr(2),
      Q => awaddr_hold(2),
      R => clear
    );
\awaddr_hold_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => aw_handshake,
      D => s_axi_awaddr(3),
      Q => awaddr_hold(3),
      R => clear
    );
\awaddr_hold_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => aw_handshake,
      D => s_axi_awaddr(4),
      Q => awaddr_hold(4),
      R => clear
    );
\awaddr_hold_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => aw_handshake,
      D => s_axi_awaddr(5),
      Q => awaddr_hold(5),
      R => clear
    );
bresp_error_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => pw_ticks_reg1,
      I1 => p_6_in,
      I2 => \^s_axi_bresp\(1),
      O => bresp_error_i_2_n_0
    );
bresp_error_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF5740"
    )
        port map (
      I0 => rx_packet_indicator_n_3,
      I1 => stop_request_i_3_n_0,
      I2 => reply_indicator_n_1,
      I3 => bresp_error_i_6_n_0,
      I4 => rx_packet_indicator_n_4,
      O => pw_ticks_reg1
    );
bresp_error_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFACCFA"
    )
        port map (
      I0 => s_axi_awaddr(4),
      I1 => awaddr_hold(4),
      I2 => s_axi_awaddr(5),
      I3 => aw_hold_valid,
      I4 => awaddr_hold(5),
      O => bresp_error_i_6_n_0
    );
bresp_error_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => bresp_error_i_2_n_0,
      Q => \^s_axi_bresp\(1),
      R => clear
    );
\pri_ticks_reg[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8000000"
    )
        port map (
      I0 => wstrb_hold(1),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wstrb(1),
      I3 => \pri_ticks_reg[31]_i_2_n_0\,
      I4 => \pw_ticks_reg[31]_i_4_n_0\,
      O => \pri_ticks_reg[15]_i_1_n_0\
    );
\pri_ticks_reg[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8000000"
    )
        port map (
      I0 => wstrb_hold(2),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wstrb(2),
      I3 => \pri_ticks_reg[31]_i_2_n_0\,
      I4 => \pw_ticks_reg[31]_i_4_n_0\,
      O => \pri_ticks_reg[23]_i_1_n_0\
    );
\pri_ticks_reg[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8000000"
    )
        port map (
      I0 => wstrb_hold(3),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wstrb(3),
      I3 => \pri_ticks_reg[31]_i_2_n_0\,
      I4 => \pw_ticks_reg[31]_i_4_n_0\,
      O => \pri_ticks_reg[31]_i_1_n_0\
    );
\pri_ticks_reg[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000ACC0A"
    )
        port map (
      I0 => s_axi_awaddr(3),
      I1 => awaddr_hold(3),
      I2 => s_axi_awaddr(2),
      I3 => aw_hold_valid,
      I4 => awaddr_hold(2),
      O => \pri_ticks_reg[31]_i_2_n_0\
    );
\pri_ticks_reg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8880008000000000"
    )
        port map (
      I0 => \pri_ticks_reg[31]_i_2_n_0\,
      I1 => p_6_in,
      I2 => s_axi_wstrb(0),
      I3 => w_hold_valid_reg_n_0,
      I4 => wstrb_hold(0),
      I5 => \pw_ticks_reg[7]_i_3_n_0\,
      O => \pri_ticks_reg[7]_i_1_n_0\
    );
\pri_ticks_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[0]_i_1_n_0\,
      Q => pri_ticks_reg(0),
      R => clear
    );
\pri_ticks_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[10]_i_1_n_0\,
      Q => pri_ticks_reg(10),
      R => clear
    );
\pri_ticks_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[11]_i_1_n_0\,
      Q => pri_ticks_reg(11),
      R => clear
    );
\pri_ticks_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[12]_i_1_n_0\,
      Q => pri_ticks_reg(12),
      R => clear
    );
\pri_ticks_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[13]_i_1_n_0\,
      Q => pri_ticks_reg(13),
      R => clear
    );
\pri_ticks_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[14]_i_1_n_0\,
      Q => pri_ticks_reg(14),
      R => clear
    );
\pri_ticks_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[15]_i_2_n_0\,
      Q => pri_ticks_reg(15),
      R => clear
    );
\pri_ticks_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[16]_i_1_n_0\,
      Q => pri_ticks_reg(16),
      R => clear
    );
\pri_ticks_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[17]_i_1_n_0\,
      Q => pri_ticks_reg(17),
      R => clear
    );
\pri_ticks_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[18]_i_1_n_0\,
      Q => pri_ticks_reg(18),
      R => clear
    );
\pri_ticks_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[19]_i_1_n_0\,
      Q => pri_ticks_reg(19),
      R => clear
    );
\pri_ticks_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[1]_i_1_n_0\,
      Q => pri_ticks_reg(1),
      R => clear
    );
\pri_ticks_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[20]_i_1_n_0\,
      Q => pri_ticks_reg(20),
      R => clear
    );
\pri_ticks_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[21]_i_1_n_0\,
      Q => pri_ticks_reg(21),
      R => clear
    );
\pri_ticks_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[22]_i_1_n_0\,
      Q => pri_ticks_reg(22),
      R => clear
    );
\pri_ticks_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[23]_i_1_n_0\,
      D => \pw_ticks_reg[23]_i_2_n_0\,
      Q => pri_ticks_reg(23),
      R => clear
    );
\pri_ticks_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[24]_i_1_n_0\,
      Q => pri_ticks_reg(24),
      R => clear
    );
\pri_ticks_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[25]_i_1_n_0\,
      Q => pri_ticks_reg(25),
      R => clear
    );
\pri_ticks_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[26]_i_1_n_0\,
      Q => pri_ticks_reg(26),
      R => clear
    );
\pri_ticks_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[27]_i_1_n_0\,
      Q => pri_ticks_reg(27),
      R => clear
    );
\pri_ticks_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[28]_i_1_n_0\,
      Q => pri_ticks_reg(28),
      R => clear
    );
\pri_ticks_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[29]_i_1_n_0\,
      Q => pri_ticks_reg(29),
      R => clear
    );
\pri_ticks_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[2]_i_1_n_0\,
      Q => pri_ticks_reg(2),
      R => clear
    );
\pri_ticks_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[30]_i_1_n_0\,
      Q => pri_ticks_reg(30),
      R => clear
    );
\pri_ticks_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[31]_i_1_n_0\,
      D => \pw_ticks_reg[31]_i_2_n_0\,
      Q => pri_ticks_reg(31),
      R => clear
    );
\pri_ticks_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[3]_i_1_n_0\,
      Q => pri_ticks_reg(3),
      R => clear
    );
\pri_ticks_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[4]_i_1_n_0\,
      Q => pri_ticks_reg(4),
      R => clear
    );
\pri_ticks_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[5]_i_1_n_0\,
      Q => pri_ticks_reg(5),
      R => clear
    );
\pri_ticks_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[6]_i_1_n_0\,
      Q => pri_ticks_reg(6),
      R => clear
    );
\pri_ticks_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[7]_i_1_n_0\,
      D => \pw_ticks_reg[7]_i_2_n_0\,
      Q => pri_ticks_reg(7),
      R => clear
    );
\pri_ticks_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[8]_i_1_n_0\,
      Q => pri_ticks_reg(8),
      R => clear
    );
\pri_ticks_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \pri_ticks_reg[15]_i_1_n_0\,
      D => \pw_ticks_reg[9]_i_1_n_0\,
      Q => pri_ticks_reg(9),
      R => clear
    );
pulse_core: entity work.radar_system_radar_axi_pulse_0_0_radar_pulse_timing
     port map (
      D(2) => pulse_core_n_3,
      D(1) => pulse_core_n_4,
      D(0) => pulse_core_n_5,
      Q(31 downto 0) => pw_ticks_reg(31 downto 0),
      \active_pri_ticks_reg[31]_0\(31 downto 0) => pri_ticks_reg(31 downto 0),
      busy_reg_0 => stop_request_reg_n_0,
      busy_reg_1 => start_request_reg_n_0,
      clear => clear,
      pulse_count_reg_reg(2 downto 0) => pulse_count_reg_reg(2 downto 0),
      pulse_start => pulse_start,
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(5 downto 0) => s_axi_araddr(5 downto 0),
      s_axi_araddr_0_sp_1 => pulse_core_n_6,
      s_axi_araddr_3_sp_1 => pulse_core_n_7,
      s_axi_aresetn => s_axi_aresetn,
      tx_gate_reg_0 => tx_gate
    );
\pulse_count_reg[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => pulse_count_reg_reg(0),
      O => \pulse_count_reg[0]_i_2_n_0\
    );
\pulse_count_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[0]_i_1_n_7\,
      Q => pulse_count_reg_reg(0),
      R => clear
    );
\pulse_count_reg_reg[0]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \pulse_count_reg_reg[0]_i_1_n_0\,
      CO(2) => \pulse_count_reg_reg[0]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[0]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[0]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \pulse_count_reg_reg[0]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[0]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[0]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[0]_i_1_n_7\,
      S(3 downto 1) => pulse_count_reg_reg(3 downto 1),
      S(0) => \pulse_count_reg[0]_i_2_n_0\
    );
\pulse_count_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[8]_i_1_n_5\,
      Q => pulse_count_reg_reg(10),
      R => clear
    );
\pulse_count_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[8]_i_1_n_4\,
      Q => pulse_count_reg_reg(11),
      R => clear
    );
\pulse_count_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[12]_i_1_n_7\,
      Q => pulse_count_reg_reg(12),
      R => clear
    );
\pulse_count_reg_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg_reg[8]_i_1_n_0\,
      CO(3) => \pulse_count_reg_reg[12]_i_1_n_0\,
      CO(2) => \pulse_count_reg_reg[12]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[12]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg_reg[12]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[12]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[12]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[12]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg_reg(15 downto 12)
    );
\pulse_count_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[12]_i_1_n_6\,
      Q => pulse_count_reg_reg(13),
      R => clear
    );
\pulse_count_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[12]_i_1_n_5\,
      Q => pulse_count_reg_reg(14),
      R => clear
    );
\pulse_count_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[12]_i_1_n_4\,
      Q => pulse_count_reg_reg(15),
      R => clear
    );
\pulse_count_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[16]_i_1_n_7\,
      Q => pulse_count_reg_reg(16),
      R => clear
    );
\pulse_count_reg_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg_reg[12]_i_1_n_0\,
      CO(3) => \pulse_count_reg_reg[16]_i_1_n_0\,
      CO(2) => \pulse_count_reg_reg[16]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[16]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg_reg[16]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[16]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[16]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[16]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg_reg(19 downto 16)
    );
\pulse_count_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[16]_i_1_n_6\,
      Q => pulse_count_reg_reg(17),
      R => clear
    );
\pulse_count_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[16]_i_1_n_5\,
      Q => pulse_count_reg_reg(18),
      R => clear
    );
\pulse_count_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[16]_i_1_n_4\,
      Q => pulse_count_reg_reg(19),
      R => clear
    );
\pulse_count_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[0]_i_1_n_6\,
      Q => pulse_count_reg_reg(1),
      R => clear
    );
\pulse_count_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[20]_i_1_n_7\,
      Q => pulse_count_reg_reg(20),
      R => clear
    );
\pulse_count_reg_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg_reg[16]_i_1_n_0\,
      CO(3) => \pulse_count_reg_reg[20]_i_1_n_0\,
      CO(2) => \pulse_count_reg_reg[20]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[20]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg_reg[20]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[20]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[20]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[20]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg_reg(23 downto 20)
    );
\pulse_count_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[20]_i_1_n_6\,
      Q => pulse_count_reg_reg(21),
      R => clear
    );
\pulse_count_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[20]_i_1_n_5\,
      Q => pulse_count_reg_reg(22),
      R => clear
    );
\pulse_count_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[20]_i_1_n_4\,
      Q => pulse_count_reg_reg(23),
      R => clear
    );
\pulse_count_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[24]_i_1_n_7\,
      Q => pulse_count_reg_reg(24),
      R => clear
    );
\pulse_count_reg_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg_reg[20]_i_1_n_0\,
      CO(3) => \pulse_count_reg_reg[24]_i_1_n_0\,
      CO(2) => \pulse_count_reg_reg[24]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[24]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg_reg[24]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[24]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[24]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[24]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg_reg(27 downto 24)
    );
\pulse_count_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[24]_i_1_n_6\,
      Q => pulse_count_reg_reg(25),
      R => clear
    );
\pulse_count_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[24]_i_1_n_5\,
      Q => pulse_count_reg_reg(26),
      R => clear
    );
\pulse_count_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[24]_i_1_n_4\,
      Q => pulse_count_reg_reg(27),
      R => clear
    );
\pulse_count_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[28]_i_1_n_7\,
      Q => pulse_count_reg_reg(28),
      R => clear
    );
\pulse_count_reg_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg_reg[24]_i_1_n_0\,
      CO(3) => \NLW_pulse_count_reg_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \pulse_count_reg_reg[28]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[28]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg_reg[28]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[28]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[28]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[28]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg_reg(31 downto 28)
    );
\pulse_count_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[28]_i_1_n_6\,
      Q => pulse_count_reg_reg(29),
      R => clear
    );
\pulse_count_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[0]_i_1_n_5\,
      Q => pulse_count_reg_reg(2),
      R => clear
    );
\pulse_count_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[28]_i_1_n_5\,
      Q => pulse_count_reg_reg(30),
      R => clear
    );
\pulse_count_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[28]_i_1_n_4\,
      Q => pulse_count_reg_reg(31),
      R => clear
    );
\pulse_count_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[0]_i_1_n_4\,
      Q => pulse_count_reg_reg(3),
      R => clear
    );
\pulse_count_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[4]_i_1_n_7\,
      Q => pulse_count_reg_reg(4),
      R => clear
    );
\pulse_count_reg_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg_reg[0]_i_1_n_0\,
      CO(3) => \pulse_count_reg_reg[4]_i_1_n_0\,
      CO(2) => \pulse_count_reg_reg[4]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[4]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg_reg[4]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[4]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[4]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[4]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg_reg(7 downto 4)
    );
\pulse_count_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[4]_i_1_n_6\,
      Q => pulse_count_reg_reg(5),
      R => clear
    );
\pulse_count_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[4]_i_1_n_5\,
      Q => pulse_count_reg_reg(6),
      R => clear
    );
\pulse_count_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[4]_i_1_n_4\,
      Q => pulse_count_reg_reg(7),
      R => clear
    );
\pulse_count_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[8]_i_1_n_7\,
      Q => pulse_count_reg_reg(8),
      R => clear
    );
\pulse_count_reg_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \pulse_count_reg_reg[4]_i_1_n_0\,
      CO(3) => \pulse_count_reg_reg[8]_i_1_n_0\,
      CO(2) => \pulse_count_reg_reg[8]_i_1_n_1\,
      CO(1) => \pulse_count_reg_reg[8]_i_1_n_2\,
      CO(0) => \pulse_count_reg_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \pulse_count_reg_reg[8]_i_1_n_4\,
      O(2) => \pulse_count_reg_reg[8]_i_1_n_5\,
      O(1) => \pulse_count_reg_reg[8]_i_1_n_6\,
      O(0) => \pulse_count_reg_reg[8]_i_1_n_7\,
      S(3 downto 0) => pulse_count_reg_reg(11 downto 8)
    );
\pulse_count_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => pulse_start,
      D => \pulse_count_reg_reg[8]_i_1_n_6\,
      Q => pulse_count_reg_reg(9),
      R => clear
    );
\pw_ticks_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(0),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(0),
      O => \pw_ticks_reg[0]_i_1_n_0\
    );
\pw_ticks_reg[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(10),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(10),
      O => \pw_ticks_reg[10]_i_1_n_0\
    );
\pw_ticks_reg[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(11),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(11),
      O => \pw_ticks_reg[11]_i_1_n_0\
    );
\pw_ticks_reg[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(12),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(12),
      O => \pw_ticks_reg[12]_i_1_n_0\
    );
\pw_ticks_reg[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(13),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(13),
      O => \pw_ticks_reg[13]_i_1_n_0\
    );
\pw_ticks_reg[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(14),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(14),
      O => \pw_ticks_reg[14]_i_1_n_0\
    );
\pw_ticks_reg[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8000000"
    )
        port map (
      I0 => wstrb_hold(1),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wstrb(1),
      I3 => \pw_ticks_reg[31]_i_3_n_0\,
      I4 => \pw_ticks_reg[31]_i_4_n_0\,
      O => p_1_in(15)
    );
\pw_ticks_reg[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(15),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(15),
      O => \pw_ticks_reg[15]_i_2_n_0\
    );
\pw_ticks_reg[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(16),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(16),
      O => \pw_ticks_reg[16]_i_1_n_0\
    );
\pw_ticks_reg[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(17),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(17),
      O => \pw_ticks_reg[17]_i_1_n_0\
    );
\pw_ticks_reg[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(18),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(18),
      O => \pw_ticks_reg[18]_i_1_n_0\
    );
\pw_ticks_reg[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(19),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(19),
      O => \pw_ticks_reg[19]_i_1_n_0\
    );
\pw_ticks_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(1),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(1),
      O => \pw_ticks_reg[1]_i_1_n_0\
    );
\pw_ticks_reg[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(20),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(20),
      O => \pw_ticks_reg[20]_i_1_n_0\
    );
\pw_ticks_reg[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(21),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(21),
      O => \pw_ticks_reg[21]_i_1_n_0\
    );
\pw_ticks_reg[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(22),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(22),
      O => \pw_ticks_reg[22]_i_1_n_0\
    );
\pw_ticks_reg[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8000000"
    )
        port map (
      I0 => wstrb_hold(2),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wstrb(2),
      I3 => \pw_ticks_reg[31]_i_3_n_0\,
      I4 => \pw_ticks_reg[31]_i_4_n_0\,
      O => p_1_in(23)
    );
\pw_ticks_reg[23]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(23),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(23),
      O => \pw_ticks_reg[23]_i_2_n_0\
    );
\pw_ticks_reg[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(24),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(24),
      O => \pw_ticks_reg[24]_i_1_n_0\
    );
\pw_ticks_reg[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(25),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(25),
      O => \pw_ticks_reg[25]_i_1_n_0\
    );
\pw_ticks_reg[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(26),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(26),
      O => \pw_ticks_reg[26]_i_1_n_0\
    );
\pw_ticks_reg[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(27),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(27),
      O => \pw_ticks_reg[27]_i_1_n_0\
    );
\pw_ticks_reg[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(28),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(28),
      O => \pw_ticks_reg[28]_i_1_n_0\
    );
\pw_ticks_reg[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(29),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(29),
      O => \pw_ticks_reg[29]_i_1_n_0\
    );
\pw_ticks_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(2),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(2),
      O => \pw_ticks_reg[2]_i_1_n_0\
    );
\pw_ticks_reg[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(30),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(30),
      O => \pw_ticks_reg[30]_i_1_n_0\
    );
\pw_ticks_reg[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B8000000"
    )
        port map (
      I0 => wstrb_hold(3),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wstrb(3),
      I3 => \pw_ticks_reg[31]_i_3_n_0\,
      I4 => \pw_ticks_reg[31]_i_4_n_0\,
      O => p_1_in(31)
    );
\pw_ticks_reg[31]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(31),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(31),
      O => \pw_ticks_reg[31]_i_2_n_0\
    );
\pw_ticks_reg[31]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000ACC0A"
    )
        port map (
      I0 => s_axi_awaddr(2),
      I1 => awaddr_hold(2),
      I2 => s_axi_awaddr(3),
      I3 => aw_hold_valid,
      I4 => awaddr_hold(3),
      O => \pw_ticks_reg[31]_i_3_n_0\
    );
\pw_ticks_reg[31]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => pw_ticks_reg1,
      I1 => stop_request_i_2_n_0,
      I2 => p_6_in,
      O => \pw_ticks_reg[31]_i_4_n_0\
    );
\pw_ticks_reg[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(3),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(3),
      O => \pw_ticks_reg[3]_i_1_n_0\
    );
\pw_ticks_reg[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(4),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(4),
      O => \pw_ticks_reg[4]_i_1_n_0\
    );
\pw_ticks_reg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(5),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(5),
      O => \pw_ticks_reg[5]_i_1_n_0\
    );
\pw_ticks_reg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(6),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(6),
      O => \pw_ticks_reg[6]_i_1_n_0\
    );
\pw_ticks_reg[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8880008000000000"
    )
        port map (
      I0 => \pw_ticks_reg[31]_i_3_n_0\,
      I1 => p_6_in,
      I2 => s_axi_wstrb(0),
      I3 => w_hold_valid_reg_n_0,
      I4 => wstrb_hold(0),
      I5 => \pw_ticks_reg[7]_i_3_n_0\,
      O => p_1_in(7)
    );
\pw_ticks_reg[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(7),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(7),
      O => \pw_ticks_reg[7]_i_2_n_0\
    );
\pw_ticks_reg[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => stop_request_i_2_n_0,
      I1 => pw_ticks_reg1,
      O => \pw_ticks_reg[7]_i_3_n_0\
    );
\pw_ticks_reg[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(8),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(8),
      O => \pw_ticks_reg[8]_i_1_n_0\
    );
\pw_ticks_reg[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wdata_hold(9),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wdata(9),
      O => \pw_ticks_reg[9]_i_1_n_0\
    );
\pw_ticks_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[0]_i_1_n_0\,
      Q => pw_ticks_reg(0),
      R => clear
    );
\pw_ticks_reg_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[10]_i_1_n_0\,
      Q => pw_ticks_reg(10),
      R => clear
    );
\pw_ticks_reg_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[11]_i_1_n_0\,
      Q => pw_ticks_reg(11),
      R => clear
    );
\pw_ticks_reg_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[12]_i_1_n_0\,
      Q => pw_ticks_reg(12),
      R => clear
    );
\pw_ticks_reg_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[13]_i_1_n_0\,
      Q => pw_ticks_reg(13),
      R => clear
    );
\pw_ticks_reg_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[14]_i_1_n_0\,
      Q => pw_ticks_reg(14),
      R => clear
    );
\pw_ticks_reg_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[15]_i_2_n_0\,
      Q => pw_ticks_reg(15),
      R => clear
    );
\pw_ticks_reg_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[16]_i_1_n_0\,
      Q => pw_ticks_reg(16),
      R => clear
    );
\pw_ticks_reg_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[17]_i_1_n_0\,
      Q => pw_ticks_reg(17),
      R => clear
    );
\pw_ticks_reg_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[18]_i_1_n_0\,
      Q => pw_ticks_reg(18),
      R => clear
    );
\pw_ticks_reg_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[19]_i_1_n_0\,
      Q => pw_ticks_reg(19),
      R => clear
    );
\pw_ticks_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[1]_i_1_n_0\,
      Q => pw_ticks_reg(1),
      R => clear
    );
\pw_ticks_reg_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[20]_i_1_n_0\,
      Q => pw_ticks_reg(20),
      R => clear
    );
\pw_ticks_reg_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[21]_i_1_n_0\,
      Q => pw_ticks_reg(21),
      R => clear
    );
\pw_ticks_reg_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[22]_i_1_n_0\,
      Q => pw_ticks_reg(22),
      R => clear
    );
\pw_ticks_reg_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(23),
      D => \pw_ticks_reg[23]_i_2_n_0\,
      Q => pw_ticks_reg(23),
      R => clear
    );
\pw_ticks_reg_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[24]_i_1_n_0\,
      Q => pw_ticks_reg(24),
      R => clear
    );
\pw_ticks_reg_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[25]_i_1_n_0\,
      Q => pw_ticks_reg(25),
      R => clear
    );
\pw_ticks_reg_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[26]_i_1_n_0\,
      Q => pw_ticks_reg(26),
      R => clear
    );
\pw_ticks_reg_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[27]_i_1_n_0\,
      Q => pw_ticks_reg(27),
      R => clear
    );
\pw_ticks_reg_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[28]_i_1_n_0\,
      Q => pw_ticks_reg(28),
      R => clear
    );
\pw_ticks_reg_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[29]_i_1_n_0\,
      Q => pw_ticks_reg(29),
      R => clear
    );
\pw_ticks_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[2]_i_1_n_0\,
      Q => pw_ticks_reg(2),
      R => clear
    );
\pw_ticks_reg_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[30]_i_1_n_0\,
      Q => pw_ticks_reg(30),
      R => clear
    );
\pw_ticks_reg_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(31),
      D => \pw_ticks_reg[31]_i_2_n_0\,
      Q => pw_ticks_reg(31),
      R => clear
    );
\pw_ticks_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[3]_i_1_n_0\,
      Q => pw_ticks_reg(3),
      R => clear
    );
\pw_ticks_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[4]_i_1_n_0\,
      Q => pw_ticks_reg(4),
      R => clear
    );
\pw_ticks_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[5]_i_1_n_0\,
      Q => pw_ticks_reg(5),
      R => clear
    );
\pw_ticks_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[6]_i_1_n_0\,
      Q => pw_ticks_reg(6),
      R => clear
    );
\pw_ticks_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(7),
      D => \pw_ticks_reg[7]_i_2_n_0\,
      Q => pw_ticks_reg(7),
      R => clear
    );
\pw_ticks_reg_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[8]_i_1_n_0\,
      Q => pw_ticks_reg(8),
      R => clear
    );
\pw_ticks_reg_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => p_1_in(15),
      D => \pw_ticks_reg[9]_i_1_n_0\,
      Q => pw_ticks_reg(9),
      R => clear
    );
reply_indicator: entity work.radar_system_radar_axi_pulse_0_0_radar_event_led
     port map (
      Q(0) => awaddr_hold(2),
      aw_hold_valid => aw_hold_valid,
      \awaddr_hold_reg[2]\ => reply_indicator_n_1,
      clear => clear,
      \phase_reg[0]_0\ => rx_packet_indicator_n_1,
      reply_queued_led => reply_queued_led,
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      s_axi_awaddr(0) => s_axi_awaddr(2)
    );
result_indicator: entity work.radar_system_radar_axi_pulse_0_0_radar_event_led_0
     port map (
      Q(0) => wdata_hold(0),
      aw_hold_valid => aw_hold_valid,
      clear => clear,
      led_i_3_0 => rx_packet_indicator_n_4,
      led_i_3_1 => rx_packet_indicator_n_3,
      led_i_3_2(0) => awaddr_hold(3),
      led_i_3_3 => reply_indicator_n_1,
      \phase_reg[3]_0\ => w_hold_valid_reg_n_0,
      \phase_reg[3]_1\ => rx_packet_indicator_n_2,
      result_led => result_led,
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      s_axi_awaddr(0) => s_axi_awaddr(3),
      s_axi_wdata(0) => s_axi_wdata(0)
    );
rresp_error_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFA9"
    )
        port map (
      I0 => s_axi_araddr(4),
      I1 => s_axi_araddr(2),
      I2 => s_axi_araddr(3),
      I3 => s_axi_araddr(5),
      I4 => s_axi_araddr(1),
      I5 => s_axi_araddr(0),
      O => rresp_error_i_1_n_0
    );
rresp_error_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => rresp_error_i_1_n_0,
      Q => \^s_axi_rresp\(1),
      R => clear
    );
rx_packet_indicator: entity work.radar_system_radar_axi_pulse_0_0_radar_event_led_1
     port map (
      Q(5 downto 0) => awaddr_hold(5 downto 0),
      aw_hold_valid => aw_hold_valid,
      clear => clear,
      led_i_3(0) => wstrb_hold(0),
      p_6_in => p_6_in,
      \phase_reg[0]_0\(0) => wdata_hold(0),
      \phase_reg[0]_1\ => w_hold_valid_reg_n_0,
      \phase_reg[0]_2\ => reply_indicator_n_1,
      \pw_ticks_reg_reg[0]\ => \^s_axi_bvalid\,
      rx_packet_led => rx_packet_led,
      s_axi_aclk => s_axi_aclk,
      s_axi_aresetn => s_axi_aresetn,
      s_axi_awaddr(5 downto 0) => s_axi_awaddr(5 downto 0),
      s_axi_awaddr_1_sp_1 => rx_packet_indicator_n_4,
      s_axi_awaddr_4_sp_1 => rx_packet_indicator_n_3,
      s_axi_awvalid => s_axi_awvalid,
      s_axi_wdata(0) => s_axi_wdata(0),
      s_axi_wstrb(0) => s_axi_wstrb(0),
      s_axi_wstrb_0_sp_1 => rx_packet_indicator_n_2,
      s_axi_wvalid => s_axi_wvalid,
      \wdata_hold_reg[0]\ => rx_packet_indicator_n_1
    );
s_axi_arready_INST_0: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^s_axi_rvalid\,
      O => s_axi_arready
    );
s_axi_awready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aw_hold_valid,
      I1 => \^s_axi_bvalid\,
      O => s_axi_awready
    );
s_axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"55555555FCFCFC00"
    )
        port map (
      I0 => s_axi_bready,
      I1 => s_axi_awvalid,
      I2 => aw_hold_valid,
      I3 => w_hold_valid_reg_n_0,
      I4 => s_axi_wvalid,
      I5 => \^s_axi_bvalid\,
      O => s_axi_bvalid_i_1_n_0
    );
s_axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => s_axi_bvalid_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => clear
    );
\s_axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(10),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(10),
      I4 => pw_ticks_reg(10),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[10]_i_1_n_0\
    );
\s_axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(11),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(11),
      I4 => pw_ticks_reg(11),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[11]_i_1_n_0\
    );
\s_axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(12),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(12),
      I4 => pw_ticks_reg(12),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[12]_i_1_n_0\
    );
\s_axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(13),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(13),
      I4 => pw_ticks_reg(13),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[13]_i_1_n_0\
    );
\s_axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(14),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(14),
      I4 => pw_ticks_reg(14),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[14]_i_1_n_0\
    );
\s_axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(15),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(15),
      I4 => pw_ticks_reg(15),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[15]_i_1_n_0\
    );
\s_axi_rdata[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(16),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(16),
      I4 => pw_ticks_reg(16),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[16]_i_1_n_0\
    );
\s_axi_rdata[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(17),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(17),
      I4 => pw_ticks_reg(17),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[17]_i_1_n_0\
    );
\s_axi_rdata[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(18),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(18),
      I4 => pw_ticks_reg(18),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[18]_i_1_n_0\
    );
\s_axi_rdata[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(19),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(19),
      I4 => pw_ticks_reg(19),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[19]_i_1_n_0\
    );
\s_axi_rdata[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(20),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(20),
      I4 => pw_ticks_reg(20),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[20]_i_1_n_0\
    );
\s_axi_rdata[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(21),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(21),
      I4 => pw_ticks_reg(21),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[21]_i_1_n_0\
    );
\s_axi_rdata[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(22),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(22),
      I4 => pw_ticks_reg(22),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[22]_i_1_n_0\
    );
\s_axi_rdata[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(23),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(23),
      I4 => pw_ticks_reg(23),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[23]_i_1_n_0\
    );
\s_axi_rdata[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(24),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(24),
      I4 => pw_ticks_reg(24),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[24]_i_1_n_0\
    );
\s_axi_rdata[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(25),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(25),
      I4 => pw_ticks_reg(25),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[25]_i_1_n_0\
    );
\s_axi_rdata[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(26),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(26),
      I4 => pw_ticks_reg(26),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[26]_i_1_n_0\
    );
\s_axi_rdata[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(27),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(27),
      I4 => pw_ticks_reg(27),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[27]_i_1_n_0\
    );
\s_axi_rdata[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(28),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(28),
      I4 => pw_ticks_reg(28),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[28]_i_1_n_0\
    );
\s_axi_rdata[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(29),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(29),
      I4 => pw_ticks_reg(29),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[29]_i_1_n_0\
    );
\s_axi_rdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(30),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(30),
      I4 => pw_ticks_reg(30),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[30]_i_1_n_0\
    );
\s_axi_rdata[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^s_axi_rvalid\,
      O => \s_axi_rdata[31]_i_1_n_0\
    );
\s_axi_rdata[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(31),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(31),
      I4 => pw_ticks_reg(31),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[31]_i_2_n_0\
    );
\s_axi_rdata[31]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000002"
    )
        port map (
      I0 => s_axi_araddr(2),
      I1 => s_axi_araddr(4),
      I2 => s_axi_araddr(5),
      I3 => s_axi_araddr(1),
      I4 => s_axi_araddr(0),
      I5 => s_axi_araddr(3),
      O => \s_axi_rdata[31]_i_5_n_0\
    );
\s_axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(3),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(3),
      I4 => pw_ticks_reg(3),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[3]_i_1_n_0\
    );
\s_axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(4),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(4),
      I4 => pw_ticks_reg(4),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[4]_i_1_n_0\
    );
\s_axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(5),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(5),
      I4 => pw_ticks_reg(5),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[5]_i_1_n_0\
    );
\s_axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(6),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(6),
      I4 => pw_ticks_reg(6),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[6]_i_1_n_0\
    );
\s_axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(7),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(7),
      I4 => pw_ticks_reg(7),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[7]_i_1_n_0\
    );
\s_axi_rdata[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(8),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(8),
      I4 => pw_ticks_reg(8),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[8]_i_1_n_0\
    );
\s_axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => pulse_core_n_7,
      I1 => pulse_count_reg_reg(9),
      I2 => pulse_core_n_6,
      I3 => pri_ticks_reg(9),
      I4 => pw_ticks_reg(9),
      I5 => \s_axi_rdata[31]_i_5_n_0\,
      O => \s_axi_rdata[9]_i_1_n_0\
    );
\s_axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => pulse_core_n_5,
      Q => s_axi_rdata(0),
      R => clear
    );
\s_axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[10]_i_1_n_0\,
      Q => s_axi_rdata(10),
      R => clear
    );
\s_axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[11]_i_1_n_0\,
      Q => s_axi_rdata(11),
      R => clear
    );
\s_axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[12]_i_1_n_0\,
      Q => s_axi_rdata(12),
      R => clear
    );
\s_axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[13]_i_1_n_0\,
      Q => s_axi_rdata(13),
      R => clear
    );
\s_axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[14]_i_1_n_0\,
      Q => s_axi_rdata(14),
      R => clear
    );
\s_axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[15]_i_1_n_0\,
      Q => s_axi_rdata(15),
      R => clear
    );
\s_axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[16]_i_1_n_0\,
      Q => s_axi_rdata(16),
      R => clear
    );
\s_axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[17]_i_1_n_0\,
      Q => s_axi_rdata(17),
      R => clear
    );
\s_axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[18]_i_1_n_0\,
      Q => s_axi_rdata(18),
      R => clear
    );
\s_axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[19]_i_1_n_0\,
      Q => s_axi_rdata(19),
      R => clear
    );
\s_axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => pulse_core_n_4,
      Q => s_axi_rdata(1),
      R => clear
    );
\s_axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[20]_i_1_n_0\,
      Q => s_axi_rdata(20),
      R => clear
    );
\s_axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[21]_i_1_n_0\,
      Q => s_axi_rdata(21),
      R => clear
    );
\s_axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[22]_i_1_n_0\,
      Q => s_axi_rdata(22),
      R => clear
    );
\s_axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[23]_i_1_n_0\,
      Q => s_axi_rdata(23),
      R => clear
    );
\s_axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[24]_i_1_n_0\,
      Q => s_axi_rdata(24),
      R => clear
    );
\s_axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[25]_i_1_n_0\,
      Q => s_axi_rdata(25),
      R => clear
    );
\s_axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[26]_i_1_n_0\,
      Q => s_axi_rdata(26),
      R => clear
    );
\s_axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[27]_i_1_n_0\,
      Q => s_axi_rdata(27),
      R => clear
    );
\s_axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[28]_i_1_n_0\,
      Q => s_axi_rdata(28),
      R => clear
    );
\s_axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[29]_i_1_n_0\,
      Q => s_axi_rdata(29),
      R => clear
    );
\s_axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => pulse_core_n_3,
      Q => s_axi_rdata(2),
      R => clear
    );
\s_axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[30]_i_1_n_0\,
      Q => s_axi_rdata(30),
      R => clear
    );
\s_axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[31]_i_2_n_0\,
      Q => s_axi_rdata(31),
      R => clear
    );
\s_axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[3]_i_1_n_0\,
      Q => s_axi_rdata(3),
      R => clear
    );
\s_axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[4]_i_1_n_0\,
      Q => s_axi_rdata(4),
      R => clear
    );
\s_axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[5]_i_1_n_0\,
      Q => s_axi_rdata(5),
      R => clear
    );
\s_axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[6]_i_1_n_0\,
      Q => s_axi_rdata(6),
      R => clear
    );
\s_axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[7]_i_1_n_0\,
      Q => s_axi_rdata(7),
      R => clear
    );
\s_axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[8]_i_1_n_0\,
      Q => s_axi_rdata(8),
      R => clear
    );
\s_axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => \s_axi_rdata[31]_i_1_n_0\,
      D => \s_axi_rdata[9]_i_1_n_0\,
      Q => s_axi_rdata(9),
      R => clear
    );
s_axi_rvalid_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2E"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^s_axi_rvalid\,
      I2 => s_axi_rready,
      O => s_axi_rvalid_i_1_n_0
    );
s_axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => s_axi_rvalid_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => clear
    );
s_axi_wready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => w_hold_valid_reg_n_0,
      I1 => \^s_axi_bvalid\,
      O => s_axi_wready
    );
start_request_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000200000"
    )
        port map (
      I0 => stop_request_i_2_n_0,
      I1 => reply_indicator_n_1,
      I2 => \p_1_in__0\,
      I3 => stop_request_i_3_n_0,
      I4 => \pw_ticks_reg[0]_i_1_n_0\,
      I5 => stop_request,
      O => start_request_i_1_n_0
    );
start_request_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => start_request_i_1_n_0,
      Q => start_request_reg_n_0,
      R => '0'
    );
stop_request_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000200000"
    )
        port map (
      I0 => stop_request_i_2_n_0,
      I1 => reply_indicator_n_1,
      I2 => \pw_ticks_reg[1]_i_1_n_0\,
      I3 => stop_request_i_3_n_0,
      I4 => \p_1_in__0\,
      I5 => stop_request,
      O => stop_request_i_1_n_0
    );
stop_request_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000440347"
    )
        port map (
      I0 => awaddr_hold(5),
      I1 => aw_hold_valid,
      I2 => s_axi_awaddr(5),
      I3 => awaddr_hold(4),
      I4 => s_axi_awaddr(4),
      I5 => rx_packet_indicator_n_4,
      O => stop_request_i_2_n_0
    );
stop_request_i_3: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => awaddr_hold(3),
      I1 => aw_hold_valid,
      I2 => s_axi_awaddr(3),
      O => stop_request_i_3_n_0
    );
stop_request_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => wstrb_hold(0),
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wstrb(0),
      O => \p_1_in__0\
    );
stop_request_i_5: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DF"
    )
        port map (
      I0 => p_6_in,
      I1 => pw_ticks_reg1,
      I2 => s_axi_aresetn,
      O => stop_request
    );
stop_request_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => stop_request_i_1_n_0,
      Q => stop_request_reg_n_0,
      R => '0'
    );
w_hold_valid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"880088008800AA20"
    )
        port map (
      I0 => s_axi_aresetn,
      I1 => \^s_axi_bvalid\,
      I2 => s_axi_wvalid,
      I3 => w_hold_valid_reg_n_0,
      I4 => aw_hold_valid,
      I5 => s_axi_awvalid,
      O => w_hold_valid_i_1_n_0
    );
w_hold_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => '1',
      D => w_hold_valid_i_1_n_0,
      Q => w_hold_valid_reg_n_0,
      R => '0'
    );
\wdata_hold[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => \^s_axi_bvalid\,
      I1 => w_hold_valid_reg_n_0,
      I2 => s_axi_wvalid,
      O => w_handshake
    );
\wdata_hold_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(0),
      Q => wdata_hold(0),
      R => clear
    );
\wdata_hold_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(10),
      Q => wdata_hold(10),
      R => clear
    );
\wdata_hold_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(11),
      Q => wdata_hold(11),
      R => clear
    );
\wdata_hold_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(12),
      Q => wdata_hold(12),
      R => clear
    );
\wdata_hold_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(13),
      Q => wdata_hold(13),
      R => clear
    );
\wdata_hold_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(14),
      Q => wdata_hold(14),
      R => clear
    );
\wdata_hold_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(15),
      Q => wdata_hold(15),
      R => clear
    );
\wdata_hold_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(16),
      Q => wdata_hold(16),
      R => clear
    );
\wdata_hold_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(17),
      Q => wdata_hold(17),
      R => clear
    );
\wdata_hold_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(18),
      Q => wdata_hold(18),
      R => clear
    );
\wdata_hold_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(19),
      Q => wdata_hold(19),
      R => clear
    );
\wdata_hold_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(1),
      Q => wdata_hold(1),
      R => clear
    );
\wdata_hold_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(20),
      Q => wdata_hold(20),
      R => clear
    );
\wdata_hold_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(21),
      Q => wdata_hold(21),
      R => clear
    );
\wdata_hold_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(22),
      Q => wdata_hold(22),
      R => clear
    );
\wdata_hold_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(23),
      Q => wdata_hold(23),
      R => clear
    );
\wdata_hold_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(24),
      Q => wdata_hold(24),
      R => clear
    );
\wdata_hold_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(25),
      Q => wdata_hold(25),
      R => clear
    );
\wdata_hold_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(26),
      Q => wdata_hold(26),
      R => clear
    );
\wdata_hold_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(27),
      Q => wdata_hold(27),
      R => clear
    );
\wdata_hold_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(28),
      Q => wdata_hold(28),
      R => clear
    );
\wdata_hold_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(29),
      Q => wdata_hold(29),
      R => clear
    );
\wdata_hold_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(2),
      Q => wdata_hold(2),
      R => clear
    );
\wdata_hold_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(30),
      Q => wdata_hold(30),
      R => clear
    );
\wdata_hold_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(31),
      Q => wdata_hold(31),
      R => clear
    );
\wdata_hold_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(3),
      Q => wdata_hold(3),
      R => clear
    );
\wdata_hold_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(4),
      Q => wdata_hold(4),
      R => clear
    );
\wdata_hold_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(5),
      Q => wdata_hold(5),
      R => clear
    );
\wdata_hold_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(6),
      Q => wdata_hold(6),
      R => clear
    );
\wdata_hold_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(7),
      Q => wdata_hold(7),
      R => clear
    );
\wdata_hold_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(8),
      Q => wdata_hold(8),
      R => clear
    );
\wdata_hold_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wdata(9),
      Q => wdata_hold(9),
      R => clear
    );
\wstrb_hold_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wstrb(0),
      Q => wstrb_hold(0),
      R => clear
    );
\wstrb_hold_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wstrb(1),
      Q => wstrb_hold(1),
      R => clear
    );
\wstrb_hold_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wstrb(2),
      Q => wstrb_hold(2),
      R => clear
    );
\wstrb_hold_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s_axi_aclk,
      CE => w_handshake,
      D => s_axi_wstrb(3),
      Q => wstrb_hold(3),
      R => clear
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity radar_system_radar_axi_pulse_0_0 is
  port (
    s_axi_aclk : in STD_LOGIC;
    s_axi_aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    tx_gate : out STD_LOGIC;
    rx_packet_led : out STD_LOGIC;
    result_led : out STD_LOGIC;
    reply_queued_led : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of radar_system_radar_axi_pulse_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of radar_system_radar_axi_pulse_0_0 : entity is "radar_system_radar_axi_pulse_0_0,radar_axi_pulse,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of radar_system_radar_axi_pulse_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of radar_system_radar_axi_pulse_0_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of radar_system_radar_axi_pulse_0_0 : entity is "radar_axi_pulse,Vivado 2024.2";
end radar_system_radar_axi_pulse_0_0;

architecture STRUCTURE of radar_system_radar_axi_pulse_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s_axi_bresp\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \^s_axi_rresp\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal NLW_inst_s_axi_bresp_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_inst_s_axi_rresp_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  attribute COUNTER_WIDTH : integer;
  attribute COUNTER_WIDTH of inst : label is 32;
  attribute REG_CONTROL : string;
  attribute REG_CONTROL of inst : label is "6'b000000";
  attribute REG_PRI_TICKS : string;
  attribute REG_PRI_TICKS of inst : label is "6'b001000";
  attribute REG_PULSE_COUNT : string;
  attribute REG_PULSE_COUNT of inst : label is "6'b010000";
  attribute REG_PW_TICKS : string;
  attribute REG_PW_TICKS of inst : label is "6'b000100";
  attribute REG_REPLY_EVENT : string;
  attribute REG_REPLY_EVENT of inst : label is "6'b011100";
  attribute REG_RESULT_EVENT : string;
  attribute REG_RESULT_EVENT of inst : label is "6'b010100";
  attribute REG_RX_EVENT : string;
  attribute REG_RX_EVENT of inst : label is "6'b011000";
  attribute REG_STATUS : string;
  attribute REG_STATUS of inst : label is "6'b001100";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S_AXI_ACLK CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of s_axi_aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s_axi_aclk : signal is "XIL_INTERFACENAME S_AXI_ACLK, ASSOCIATED_BUSIF S_AXI, ASSOCIATED_RESET S_AXI_ARESETN, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN radar_system_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S_AXI_ARESETN RST";
  attribute X_INTERFACE_MODE of s_axi_aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_aresetn : signal is "XIL_INTERFACENAME S_AXI_ARESETN, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S_AXI BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S_AXI RREADY";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S_AXI WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S_AXI WVALID";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI ARADDR";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S_AXI AWADDR";
  attribute X_INTERFACE_MODE of s_axi_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_awaddr : signal is "XIL_INTERFACENAME S_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN radar_system_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S_AXI RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S_AXI WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S_AXI WSTRB";
begin
  s_axi_bresp(1) <= \^s_axi_bresp\(1);
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \^s_axi_rresp\(1);
  s_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.radar_system_radar_axi_pulse_0_0_radar_axi_pulse
     port map (
      reply_queued_led => reply_queued_led,
      result_led => result_led,
      rx_packet_led => rx_packet_led,
      s_axi_aclk => s_axi_aclk,
      s_axi_araddr(5 downto 0) => s_axi_araddr(5 downto 0),
      s_axi_aresetn => s_axi_aresetn,
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(5 downto 0) => s_axi_awaddr(5 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bresp(1) => \^s_axi_bresp\(1),
      s_axi_bresp(0) => NLW_inst_s_axi_bresp_UNCONNECTED(0),
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rresp(1) => \^s_axi_rresp\(1),
      s_axi_rresp(0) => NLW_inst_s_axi_rresp_UNCONNECTED(0),
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wready => s_axi_wready,
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      tx_gate => tx_gate
    );
end STRUCTURE;
