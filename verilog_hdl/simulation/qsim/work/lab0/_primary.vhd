library verilog;
use verilog.vl_types.all;
entity lab0 is
    port(
        SW              : in     vl_logic_vector(3 downto 0);
        LEDR            : out    vl_logic_vector(2 downto 0)
    );
end lab0;
