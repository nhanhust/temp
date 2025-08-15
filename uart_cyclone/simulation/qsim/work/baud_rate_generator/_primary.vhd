library verilog;
use verilog.vl_types.all;
entity baud_rate_generator is
    port(
        rst             : in     vl_logic;
        ckht            : in     vl_logic;
        tick            : out    vl_logic
    );
end baud_rate_generator;
