entity top is
	port(clk, rst, start : in bit;
		  mosi, cs, sck, eoc : out bit;
		  data : in bit_vector(7 downto 0);
		  channel : in bit);
end top;

architecture hierarchical of top is
	component spi_dac is
		port(clk, rst, start : in bit;
				mosi, cs, sck, eoc : out bit;
				data : in bit_vector(7 downto 0);
				channel : in bit);
		end component;
begin
u0: spi_dac port map
(clk, rst, start, mosi, cs, sck, eoc, data, channel);
end hierarchical;

