library verilog;
use verilog.vl_types.all;
entity lab0_vlg_sample_tst is
    port(
        SW              : in     vl_logic_vector(3 downto 0);
        sampler_tx      : out    vl_logic
    );
end lab0_vlg_sample_tst;
