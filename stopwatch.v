module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state
);

    // Wires for Full Adder, Sums, and, Carries
    wire [5:0] sum;
    wire [5:0] carry;

    // Internal wires for DFF inputs
    wire [5:0] d_in;

    // Wires for detecting state == 59 (Binary: 111011) and rollover
    wire at_59;
    wire rollover;

    // 1. 6-BIT Ripple carry ADDER

    full_adder fa_0(.A(state[0]), .B(1'b0), .Cin(en),       .Sum(sum[0]), .Cout(carry[0]));
    full_adder fa_1(.A(state[1]), .B(1'b0), .Cin(carry[0]), .Sum(sum[1]), .Cout(carry[1]));
    full_adder fa_2(.A(state[2]), .B(1'b0), .Cin(carry[1]), .Sum(sum[2]), .Cout(carry[2]));
    full_adder fa_3(.A(state[3]), .B(1'b0), .Cin(carry[2]), .Sum(sum[3]), .Cout(carry[3]));
    full_adder fa_4(.A(state[4]), .B(1'b0), .Cin(carry[3]), .Sum(sum[4]), .Cout(carry[4]));
    full_adder fa_5(.A(state[5]), .B(1'b0), .Cin(carry[4]), .Sum(sum[5]), .Cout(carry[5]));

    // Rollover Logic
    // 59 in 6-bit binary is 111011

    assign at_59    = state[0] & state[1] & ~state[2] & state[3] & state[4] & state[5];
    assign rollover = at_59 & en;

    // Rollover Multiplexers
    mux2to1 mux_0(.I0(sum[0]), .I1(1'b0), .sel(rollover), .Y(d_in[0]));
    mux2to1 mux_1(.I0(sum[1]), .I1(1'b0), .sel(rollover), .Y(d_in[1]));
    mux2to1 mux_2(.I0(sum[2]), .I1(1'b0), .sel(rollover), .Y(d_in[2]));
    mux2to1 mux_3(.I0(sum[3]), .I1(1'b0), .sel(rollover), .Y(d_in[3]));
    mux2to1 mux_4(.I0(sum[4]), .I1(1'b0), .sel(rollover), .Y(d_in[4]));
    mux2to1 mux_5(.I0(sum[5]), .I1(1'b0), .sel(rollover), .Y(d_in[5]));

    //6-BIT State Register
    dff df_0(.Default(1'b0), .D(d_in[0]), .clk(clk), .reset(rst), .Q(state[0]));
    dff df_1(.Default(1'b0), .D(d_in[1]), .clk(clk), .reset(rst), .Q(state[1]));
    dff df_2(.Default(1'b0), .D(d_in[2]), .clk(clk), .reset(rst), .Q(state[2]));
    dff df_3(.Default(1'b0), .D(d_in[3]), .clk(clk), .reset(rst), .Q(state[3]));
    dff df_4(.Default(1'b0), .D(d_in[4]), .clk(clk), .reset(rst), .Q(state[4]));
    dff df_5(.Default(1'b0), .D(d_in[5]), .clk(clk), .reset(rst), .Q(state[5]));

endmodule
