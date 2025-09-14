library ieee;
use ieee.numeric_bit.all;

entity counter8bd is
	port(clk, rst: in bit;
		q : out bit_vector(7 downto 0));
end counter8bd;

architecture sequential of counter8bd is
begin
	process(clk, rst)
		variable count : integer range 0 to 255;
	begin
		if rst='0' then
			count := 0;
		elsif(clk'event and clk='1') then
			count := count + 1;
		end if;
		q <= bit_vector(to_unsigned(count, 8));
	end process;
end sequential;