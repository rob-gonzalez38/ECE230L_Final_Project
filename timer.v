//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output reg [5:0] state     //6-bits to represent the highest number 59
);

    always @(posedge clk or posedge rst) begin
            if (rst)                    //reset to 0 (asynchronous)
                state <= 6'd0;
            else if (load)
                state <= load_value;
            else if (en) begin          //count down
                if (state == 6'd0)
                    state <= 6'd0;      // stop at 0, do not wrap
                else
                    state <= state - 6'd1;
            end
            else
                state <= state;         // pause/hold current value
        end


endmodule