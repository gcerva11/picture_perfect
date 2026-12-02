module debouncer # (
	parameter integer clock_cycles = 1000000
)(
	input wire		clk,
	input wire		reset,
	input wire [4:0]	btn_in,
	output reg [4:0]	btn_pressed,
	output wire [4:0] 	btn_pulse
);

	reg [4:0] sync0;
	reg [4:0] sync1;
	reg [19:0] stable_cnt [0:4];

	integer i;

always @(posedge clk) begin
	if (reset) begin 
		sync0 <= 0;
		sync1 <= 0;
	end else begin
		sync0 <= btn_in;
		sync1 <= sync0;
	end 
end

always @(posedge clk) begin
	if (reset) begin 
		for (i = 0; i < 5; i = i + 1) begin 
			stable_cnt[i] <= 0;
			btn_pressed[i] = 0;
		end
	end else begin 
		for (i = 0; i < 5; i = i + 1) begin
			if (sync1[i] == btn_pressed[i]) begin 
				sync0 <= 0;
			end else if (stable_cnt[0] == clock_cycles - 1) begin 
				btn_pressed[i] <= sync1[i];
				stable_cnt <= 0;
			end else begin 
				stable_cnt[i] <= stable_cnt[i] + 1
			end
		end
	end
end

	reg [4:0] btn_pressed_prev;

assign btn_pulse = btn_pressed & ~btn_pressed_prev;

always @(posedge clk) begin
    if (reset)
        btn_pressed_prev <= 0;
    else
        btn_pressed_prev <= btn_pressed;
end

endmodule 
