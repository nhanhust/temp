library verilog;
use verilog.vl_types.all;
entity baud_rate_generator_vlg_check_tst is
    port(
        tick            : in     vl_logic;
        sampler_rx      : in     vl_logic
    );
end baud_rate_generator_vlg_check_tst;
