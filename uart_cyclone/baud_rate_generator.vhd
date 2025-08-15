library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity baud_rate_generator is
	generic
	(
		n: integer:=9;
		m: integer:=15
 	);
	port
	(
	rst: in std_logic;
	ckht: in std_logic;
	tick: out std_logic
	);
end entity;

architecture behavioral of baud_rate_generator is
	signal r_r: unsigned(n-1 downto 0);
	signal r_n: unsigned(n-1 downto 0);
begin
	process(ckht,rst)
	begin
		if rst='1' then r_r<=(others => '0');
		elsif falling_edge(ckht) then r_r <= r_n;
		end if;
	end process;
	r_n <= (others => '0') when r_r = (m-1) else r_r+1;
	tick <= '1' when r_r = (m-1) else '0';
end architecture;