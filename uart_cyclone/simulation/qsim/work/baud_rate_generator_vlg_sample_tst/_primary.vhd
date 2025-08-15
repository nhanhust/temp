library verilog;
use verilog.vl_types.all;
entity baud_rate_generator_vlg_sample_tst is
    port(
        ckht            : in     vl_logic;
        rst             : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end baud_rate_generator_vlg_sample_tst;
