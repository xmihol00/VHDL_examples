library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
entity UART_TX is
  port (
    CLK: in std_logic;
    RST: in std_logic;
    DIN: in std_logic_vector (7 downto 0);
    DIN_VLD: in std_logic;
    DIN_RDY: out std_logic;
    DOUT: out std_logic
  );
end entity;
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity uart_tx_fsm is
  port (
    clk : in std_logic;
    rst : in std_logic;
    vld : in std_logic;
    bit_end : in std_logic;
    word_end : in std_logic;
    start : out std_logic;
    stop : out std_logic;
    count : out std_logic;
    data_count : out std_logic;
    rdy : out std_logic);
end entity uart_tx_fsm;

architecture rtl of uart_tx_fsm is
  signal state : std_logic_vector (1 downto 0);
  signal next_state : std_logic_vector (1 downto 0);
  signal n81_o : std_logic;
  signal n83_o : std_logic_vector (1 downto 0);
  signal n86_q : std_logic_vector (1 downto 0);
  signal n89_o : std_logic_vector (1 downto 0);
  signal n91_o : std_logic;
  signal n93_o : std_logic_vector (1 downto 0);
  signal n95_o : std_logic;
  signal n96_o : std_logic;
  signal n98_o : std_logic_vector (1 downto 0);
  signal n100_o : std_logic;
  signal n102_o : std_logic_vector (1 downto 0);
  signal n104_o : std_logic;
  signal n105_o : std_logic_vector (3 downto 0);
  signal n107_o : std_logic_vector (1 downto 0);
  signal n111_o : std_logic;
  signal n113_o : std_logic;
  signal n115_o : std_logic;
  signal n117_o : std_logic;
  signal n118_o : std_logic_vector (3 downto 0);
  signal n122_o : std_logic;
  signal n128_o : std_logic;
  signal n133_o : std_logic;
  signal n138_o : std_logic;
  signal n143_o : std_logic;
begin
  start <= n122_o;
  stop <= n128_o;
  count <= n133_o;
  data_count <= n138_o;
  rdy <= n143_o;
  -- uart_tx_fsm.vhd:30:12
  state <= n86_q; -- (signal)
  -- uart_tx_fsm.vhd:31:12
  next_state <= n107_o; -- (signal)
  -- uart_tx_fsm.vhd:38:12
  n81_o <= '1' when rising_edge (clk) else '0';
  -- uart_tx_fsm.vhd:39:13
  n83_o <= next_state when rst = '0' else "00";
  -- uart_tx_fsm.vhd:38:9
  process (clk)
  begin
    if rising_edge (clk) then
      n86_q <= n83_o;
    end if;
  end process;
  -- uart_tx_fsm.vhd:53:17
  n89_o <= state when vld = '0' else "01";
  -- uart_tx_fsm.vhd:52:13
  n91_o <= '1' when state = "00" else '0';
  -- uart_tx_fsm.vhd:57:17
  n93_o <= state when bit_end = '0' else "10";
  -- uart_tx_fsm.vhd:56:13
  n95_o <= '1' when state = "01" else '0';
  -- uart_tx_fsm.vhd:61:34
  n96_o <= bit_end and word_end;
  -- uart_tx_fsm.vhd:61:17
  n98_o <= state when n96_o = '0' else "11";
  -- uart_tx_fsm.vhd:60:13
  n100_o <= '1' when state = "10" else '0';
  -- uart_tx_fsm.vhd:65:17
  n102_o <= state when bit_end = '0' else "00";
  -- uart_tx_fsm.vhd:64:13
  n104_o <= '1' when state = "11" else '0';
  n105_o <= n104_o & n100_o & n95_o & n91_o;
  -- uart_tx_fsm.vhd:51:9
  with n105_o select n107_o <=
    n102_o when "1000",
    n98_o when "0100",
    n93_o when "0010",
    n89_o when "0001",
    "XX" when others;
  -- uart_tx_fsm.vhd:80:13
  n111_o <= '1' when state = "00" else '0';
  -- uart_tx_fsm.vhd:84:13
  n113_o <= '1' when state = "01" else '0';
  -- uart_tx_fsm.vhd:86:13
  n115_o <= '1' when state = "10" else '0';
  -- uart_tx_fsm.vhd:88:13
  n117_o <= '1' when state = "11" else '0';
  n118_o <= n117_o & n115_o & n113_o & n111_o;
  -- uart_tx_fsm.vhd:79:9
  with n118_o select n122_o <=
    '0' when "1000",
    '0' when "0100",
    '1' when "0010",
    '0' when "0001",
    'X' when others;
  -- uart_tx_fsm.vhd:79:9
  with n118_o select n128_o <=
    '1' when "1000",
    '0' when "0100",
    '0' when "0010",
    '1' when "0001",
    'X' when others;
  -- uart_tx_fsm.vhd:79:9
  with n118_o select n133_o <=
    '1' when "1000",
    '1' when "0100",
    '1' when "0010",
    '0' when "0001",
    'X' when others;
  -- uart_tx_fsm.vhd:79:9
  with n118_o select n138_o <=
    '0' when "1000",
    '1' when "0100",
    '0' when "0010",
    '0' when "0001",
    'X' when others;
  -- uart_tx_fsm.vhd:79:9
  with n118_o select n143_o <=
    '0' when "1000",
    '0' when "0100",
    '0' when "0010",
    '1' when "0001",
    'X' when others;
end rtl;


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

architecture rtl of uart_tx is
  signal wrap_CLK: std_logic;
  signal wrap_RST: std_logic;
  subtype typwrap_DIN is std_logic_vector (7 downto 0);
  signal wrap_DIN: typwrap_DIN;
  signal wrap_DIN_VLD: std_logic;
  signal wrap_DIN_RDY: std_logic;
  signal wrap_DOUT: std_logic;
  signal din_reg : std_logic_vector (7 downto 0);
  signal din_ce : std_logic;
  signal input_rdy : std_logic;
  signal data_mux : std_logic;
  signal start_mux : std_logic;
  signal stop_mux : std_logic;
  signal cycle_cnt : std_logic_vector (3 downto 0);
  signal cycle_cnt_end : std_logic;
  signal data_cnt : std_logic_vector (2 downto 0);
  signal data_cnt_end : std_logic;
  signal start : std_logic;
  signal stop : std_logic;
  signal count : std_logic;
  signal data_count : std_logic;
  signal n3_o : std_logic;
  signal n7_o : std_logic_vector (7 downto 0);
  signal n8_q : std_logic_vector (7 downto 0);
  signal n9_o : std_logic;
  signal n11_o : std_logic;
  signal n12_o : std_logic;
  signal n14_o : std_logic;
  signal n15_o : std_logic;
  signal n17_o : std_logic;
  signal n18_o : std_logic;
  signal n20_o : std_logic;
  signal n21_o : std_logic;
  signal n23_o : std_logic;
  signal n24_o : std_logic;
  signal n26_o : std_logic;
  signal n27_o : std_logic;
  signal n29_o : std_logic;
  signal n30_o : std_logic;
  signal n32_o : std_logic;
  signal n34_o : std_logic_vector (7 downto 0);
  signal n35_o : std_logic;
  signal n37_o : std_logic;
  signal n39_o : std_logic;
  signal n41_o : std_logic;
  signal n43_o : std_logic_vector (3 downto 0);
  signal n45_o : std_logic_vector (3 downto 0);
  signal n48_q : std_logic_vector (3 downto 0);
  signal n51_o : std_logic;
  signal n52_o : std_logic;
  signal n55_o : std_logic;
  signal n57_o : std_logic_vector (2 downto 0);
  signal n58_o : std_logic_vector (2 downto 0);
  signal n60_o : std_logic_vector (2 downto 0);
  signal n63_q : std_logic_vector (2 downto 0);
  signal n66_o : std_logic;
  signal n67_o : std_logic;
  signal fsm_start : std_logic;
  signal fsm_stop : std_logic;
  signal fsm_count : std_logic;
  signal fsm_data_count : std_logic;
  signal fsm_rdy : std_logic;
  signal n74_o : std_logic;
begin
  wrap_clk <= clk;
  wrap_rst <= rst;
  wrap_din <= din;
  wrap_din_vld <= din_vld;
  din_rdy <= wrap_din_rdy;
  dout <= wrap_dout;
  wrap_DIN_RDY <= input_rdy;
  wrap_DOUT <= stop_mux;
  -- uart_tx.vhd:27:12
  din_reg <= n8_q; -- (signal)
  -- uart_tx.vhd:28:12
  din_ce <= n74_o; -- (signal)
  -- uart_tx.vhd:29:12
  input_rdy <= fsm_rdy; -- (signal)
  -- uart_tx.vhd:30:12
  data_mux <= n35_o; -- (signal)
  -- uart_tx.vhd:31:12
  start_mux <= n37_o; -- (signal)
  -- uart_tx.vhd:32:12
  stop_mux <= n39_o; -- (signal)
  -- uart_tx.vhd:33:12
  cycle_cnt <= n48_q; -- (signal)
  -- uart_tx.vhd:34:12
  cycle_cnt_end <= n52_o; -- (signal)
  -- uart_tx.vhd:35:12
  data_cnt <= n63_q; -- (signal)
  -- uart_tx.vhd:36:12
  data_cnt_end <= n67_o; -- (signal)
  -- uart_tx.vhd:37:12
  start <= fsm_start; -- (signal)
  -- uart_tx.vhd:38:12
  stop <= fsm_stop; -- (signal)
  -- uart_tx.vhd:39:12
  count <= fsm_count; -- (signal)
  -- uart_tx.vhd:40:12
  data_count <= fsm_data_count; -- (signal)
  -- uart_tx.vhd:47:12
  n3_o <= '1' when rising_edge (wrap_CLK) else '0';
  -- uart_tx.vhd:28:12
  n7_o <= din_reg when din_ce = '0' else wrap_DIN;
  -- uart_tx.vhd:47:9
  process (wrap_CLK)
  begin
    if rising_edge (wrap_CLK) then
      n8_q <= n7_o;
    end if;
  end process;
  -- uart_tx.vhd:57:20
  n9_o <= din_reg (0);
  -- uart_tx.vhd:57:24
  n11_o <= '1' when data_cnt = "000" else '0';
  -- uart_tx.vhd:58:20
  n12_o <= din_reg (1);
  -- uart_tx.vhd:58:24
  n14_o <= '1' when data_cnt = "001" else '0';
  -- uart_tx.vhd:59:20
  n15_o <= din_reg (2);
  -- uart_tx.vhd:59:24
  n17_o <= '1' when data_cnt = "010" else '0';
  -- uart_tx.vhd:60:20
  n18_o <= din_reg (3);
  -- uart_tx.vhd:60:24
  n20_o <= '1' when data_cnt = "011" else '0';
  -- uart_tx.vhd:61:20
  n21_o <= din_reg (4);
  -- uart_tx.vhd:61:24
  n23_o <= '1' when data_cnt = "100" else '0';
  -- uart_tx.vhd:62:20
  n24_o <= din_reg (5);
  -- uart_tx.vhd:62:24
  n26_o <= '1' when data_cnt = "101" else '0';
  -- uart_tx.vhd:63:20
  n27_o <= din_reg (6);
  -- uart_tx.vhd:63:24
  n29_o <= '1' when data_cnt = "110" else '0';
  -- uart_tx.vhd:64:20
  n30_o <= din_reg (7);
  -- uart_tx.vhd:64:24
  n32_o <= '1' when data_cnt = "111" else '0';
  n34_o <= n32_o & n29_o & n26_o & n23_o & n20_o & n17_o & n14_o & n11_o;
  -- uart_tx.vhd:55:5
  with n34_o select n35_o <=
    n30_o when "10000000",
    n27_o when "01000000",
    n24_o when "00100000",
    n21_o when "00010000",
    n18_o when "00001000",
    n15_o when "00000100",
    n12_o when "00000010",
    n9_o when "00000001",
    'X' when others;
  -- uart_tx.vhd:69:22
  n37_o <= data_mux when start = '0' else '0';
  -- uart_tx.vhd:71:21
  n39_o <= start_mux when stop = '0' else '1';
  -- uart_tx.vhd:78:12
  n41_o <= '1' when rising_edge (wrap_CLK) else '0';
  -- uart_tx.vhd:80:40
  n43_o <= std_logic_vector (unsigned (cycle_cnt) + unsigned'("0001"));
  -- uart_tx.vhd:79:13
  n45_o <= "0000" when count = '0' else n43_o;
  -- uart_tx.vhd:78:9
  process (wrap_CLK)
  begin
    if rising_edge (wrap_CLK) then
      n48_q <= n45_o;
    end if;
  end process;
  -- uart_tx.vhd:87:41
  n51_o <= '1' when cycle_cnt = "1111" else '0';
  -- uart_tx.vhd:87:26
  n52_o <= '0' when n51_o = '0' else '1';
  -- uart_tx.vhd:93:12
  n55_o <= '1' when rising_edge (wrap_CLK) else '0';
  -- uart_tx.vhd:96:42
  n57_o <= std_logic_vector (unsigned (data_cnt) + unsigned'("001"));
  -- uart_tx.vhd:95:17
  n58_o <= data_cnt when cycle_cnt_end = '0' else n57_o;
  -- uart_tx.vhd:94:13
  n60_o <= "000" when data_count = '0' else n58_o;
  -- uart_tx.vhd:93:9
  process (wrap_CLK)
  begin
    if rising_edge (wrap_CLK) then
      n63_q <= n60_o;
    end if;
  end process;
  -- uart_tx.vhd:104:39
  n66_o <= '1' when data_cnt = "111" else '0';
  -- uart_tx.vhd:104:25
  n67_o <= '0' when n66_o = '0' else '1';
  -- uart_tx.vhd:109:5
  fsm : entity work.uart_tx_fsm port map (
    clk => wrap_CLK,
    rst => wrap_RST,
    vld => wrap_DIN_VLD,
    bit_end => cycle_cnt_end,
    word_end => data_cnt_end,
    start => fsm_start,
    stop => fsm_stop,
    count => fsm_count,
    data_count => fsm_data_count,
    rdy => fsm_rdy);
  -- uart_tx.vhd:125:23
  n74_o <= wrap_DIN_VLD and input_rdy;
end rtl;
