module PC(
    input logic clk,
    input logic[31:0] next_pc,
    output logic[31:0] curr_pc
);
    Register RPC(.Q(curr_pc), .D(next_pc), .en(1'd1),
                 .clk(clk));
endmodule