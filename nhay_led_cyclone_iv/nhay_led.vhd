library ieee;
use ieee.std_logic_1164.all;

entity nhay_led is
	port
	( 
		clk: in std_logic;
		led: out std_logic
	);
end entity;

architecture behavioral of nhay_led is

	signal pulse: std_logic := '0';
	signal count: integer range 0 to 50000000 := 0;
	
begin
	
	counter: process(clk)
	begin
		if clk'event and clk= '1' then
			if count = 49999999 then
				count <= 0;
				pulse <= not pulse;
			else
				count <= count + 1;
			end if;
		end if;
	end process;
	
	led <= pulse;
end architecture;
