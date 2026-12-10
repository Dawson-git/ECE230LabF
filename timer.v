// D flip-flop with asynchronous, high reset
module DFF(
    input clk,
    input rst,
    input d,
    output reg q
);

always @(posedge clk or posedge rst)
    if (rst)
        q <= 0;
    else
        q <= d;

endmodule


// Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,
    input load,
    input [5:0] load_value,
    output wire [5:0] state
);

// Six D flip flops, one for each bit
wire [5:0] d;

DFF ff0(clk, rst, d[0], state[0]);
DFF ff1(clk, rst, d[1], state[1]);
DFF ff2(clk, rst, d[2], state[2]);
DFF ff3(clk, rst, d[3], state[3]);
DFF ff4(clk, rst, d[4], state[4]);
DFF ff5(clk, rst, d[5], state[5]);

// Count down using XOR 
wire [5:0] decrement;

assign decrement[0] = ~state[0];
assign decrement[1] = state[1] ^ ~state[0];
assign decrement[2] = state[2] ^ (~state[1] & ~state[0]);
assign decrement[3] = state[3] ^ (~state[2] & ~state[1] & ~state[0]);
assign decrement[4] = state[4] ^ (~state[3] & ~state[2] & ~state[1] & ~state[0]);
assign decrement[5] = state[5] ^ (~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]);

// Detect when timer reaches zero
wire zero;

assign zero = ~(state[0] | state[1] | state[2] |
                state[3] | state[4] | state[5]);


// Determine whether to count down or hold
wire [5:0] next_state;

//if enabled and not zero, decrement else hold current value
assign next_state = (en & ~zero) ? decrement : state;

// Determine whether to load or use next_state
assign d = load ? load_value : next_state;

endmodule
