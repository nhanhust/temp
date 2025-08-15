library ieee;
use ieee.std_logic_1164.all;

entity uart is
	port(
		start: in std_logic;
		clk: in std_logic;
		tx: out std_logic :='1'
		);
end entity;

architecture behavioral of uart is
	type state_type is (idle,start_bit,data_bit,stop_bit,teminate);
	signal state: state_type:=idle;
	signal buffer_tx: std_logic_vector(7 downto 0) := "01010100";
	procedure delay (t: in integer range 1000000 downto 0) is -- delay time= t *20 ns
				variable clk_count: integer range 1000000 downto 0:=0;
				begin
					if (rising_edge(clk)) then
						if (clk_count <= t) then
							clk_count := clk_count + 1;
						end if;
					end if;
				end procedure;
	begin
	process (clk)
			procedure delay (t: in integer range 1000000 downto 0) is -- delay time= t *20 ns
				variable clk_count: integer range 1000000 downto 0:=0;
				begin
					if (rising_edge(clk)) then
						if (clk_count <= t) then
							clk_count := clk_count + 1;
						end if;
					end if;
				end procedure;
		variable index: integer range 0 to 8 :=0;
		begin
			if (rising_edge(clk)) then
				case state is
					when idle =>
						tx <='1';
						if(start='1') then
							state <= start_bit;
						end if;
					when start_bit =>
						tx <= '0';
						delay(5200);
						state <= data_bit;
						index := 0;
					when data_bit =>
						if (index >=8) then
							state <= stop_bit;
						else
							tx<= buffer_tx(index);
							delay(5200);
							index := index+1;
						end if;
					when stop_bit =>
						tx <= '1';
						delay(5200);
						state <= idle;
						index := 0;
					when teminate =>
						tx <= '1';
						-- delay mot khoang thoi gian de tranh doi phim bang cach tang count
						delay(10000);
						if (start ='1') then
							index:=0;
							state <= idle;
						end if;
						--them state de tao delay giu phim
				end case;
			end if;
		
		end process;
end architecture;
