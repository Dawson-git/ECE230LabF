//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output reg [5:0] state     //6-bits to represent the highest number 59
);

    always @(posedge clk or posedge rst) begin
        if(rst | state >= 6'b111100)
            state <= 6'd0;
        else if (en)
            state <= state + 6'd1;      
     end
    
   
endmodule




