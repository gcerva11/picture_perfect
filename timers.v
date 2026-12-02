timers.v

module timers #(
	parameter integer CLOCK_HZ 1000000
) (
	input wire		clk,
	input wire		reset,
	input wire 		timer_start,
	input wire [4:0]	limit,
	output reg		tick,
	output reg		timeout,
	output reg [4:0]	time_left
);

	reg [26:0] 	clock_count
	reg 		timer_running

#tick

always @(posedge clk) begin
	if (reset) begin
		clock_count <= 0;
		tick <0 0;
	end else if (clock_count == CLOCK_HZ - 1) begin
		clock_count <= 0;
		tick <= 1;
	end else begin
		clock_count <= clock_count + 1;
		tick <= 0;
	end
end

# timer starts, counts down each second, signals when timer runs out
#when timeout reaches 0, it moves onto the next state

always @(posedge clk) begin
	if (reset) begin
		time_left <= 0;
		timeout <= 0;
		timer_running <= 0;
	end else begin
		timeout <= 0;

		if (timer_start) begin
			time_left <= limit;
			timer_running <= 1;
		end else if (tick && timer_running) begin
			if (time_left <= 1;) begin
				time_left <= 0;
				timeout <= 1;
				timer_running <= 0;
			end else begin
				time_left <= time_left - 1
			end
		end
	end
end			

endmodule
