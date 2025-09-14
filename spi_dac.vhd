entity spi_dac is
	port(clk, rst, start		: in bit;
		  mosi, cs, sck, eoc	: out bit;
		  data					: in bit_vector(7 downto 0);
		  channel				: in bit);
end spi_dac;

architecture sequential of spi_dac is
	signal busy	: bit;
	signal data_reg : bit_vector(15 downto 0);
begin	
	process(clk, rst)
		variable bit_count : integer range 0 to 15;
	begin	
		if rst='0' then
		bit_count := 0;
		busy <= '0';
		cs <= '1';
		eoc <='1';
		data_reg <= "0000000000000000";
		elsif(clk'event and clk='1') then
			if(start='1' and busy='0') then
				busy <= '1';
				data_reg <= "00100" & channel & "00" & data;
				cs <= '0';
				eoc <= '0';
				bit_count := 0;
			end if;
			if (busy='1') then
				data_reg <= data_reg(14 downto 0) & '0'; 
				if(bit_count= 15) then 
					busy<= '0';
					cs <= '1';
					eoc <= '1';
					
				end if;
				bit_count := bit_count + 1;
			end if;
		end if;
		mosi <= data_reg(15);
	end process;
	sck <= not clk;
end sequential;