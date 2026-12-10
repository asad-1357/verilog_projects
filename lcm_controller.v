/Least_common_multiple/lcm_controller.v
module lcm_controller(
input clk,
input reset,
input a_not_b,
input a_less_b,
input go_i,
output reg ld_x,
output reg ld_y,
output reg sel_x,
output reg sel_y,
output reg ld_b,
output reg ld_a,
output reg ld_d
);
reg [2:0]current_state,next_state;
parameter
	IDLE=3'b000,
	LOAD_XY=3'b001,
	LOAD_INIT=3'b010,
	CHECK=3'b011,
	OPERATION=3'b100,
	DONE=3'b101;


always @(posedge clk or posedge reset) begin

	if(reset) begin
		current_state<=IDLE;
		end
	else begin
		current_state<=next_state;
	   end	
end		

//outptu state		
always@(*)begin
		case(current_state)
			IDLE: begin
				ld_x=1'b0;ld_y=1'b0;sel_x=1'b0;sel_y=1'b0;ld_b=1'b0;ld_a=1'b0;ld_d=1'b0;
					end
			LOAD_XY: begin
				ld_x=1'b1;ld_y=1'b1;sel_x=1'b0;sel_y=1'b0;ld_b=1'b0;ld_a=1'b0;ld_d=1'b0;
						end
			LOAD_INIT: begin
				ld_x=1'b0;ld_y=1'b0;sel_x=1'b0;sel_y=1'b0;ld_b=1'b1;ld_a=1'b1;ld_d=1'b0;
						end
			CHECK: begin
					ld_x=1'b0;ld_y=1'b0;sel_x=1'b0;sel_y=1'b0;ld_b=1'b0;ld_a=1'b0;ld_d=1'b0;
						end
			OPERATION: begin
				if(a_less_b)begin
					ld_x=1'b0;ld_y=1'b0;sel_x=1'b1;sel_y=1'b0;ld_b=1'b0;ld_a=1'b1;ld_d=1'b0;
				end
				else begin
					ld_x=1'b0;ld_y=1'b0;sel_x=1'b0;sel_y=1'b1;ld_b=1'b1;ld_a=1'b0;ld_d=1'b0;
				end
							end
			DONE:begin
					ld_x=1'b0;ld_y=1'b0;sel_x=1'b0;sel_y=1'b0;ld_b=1'b0;ld_a=1'b0;ld_d=1'b1;
					end
				default:begin
					ld_x=1'b0;ld_y=1'b0;sel_x=1'b0;sel_y=1'b0;ld_b=1'b0;ld_a=1'b0;ld_d=1'b0;
							end
		endcase //case end
	end //always end
	
//next state logic	
always@(*)begin
			next_state=IDLE;
		case(current_state)
			IDLE:begin
				if(go_i)
					next_state=LOAD_XY;
				else
					next_state=IDLE;
					end
			LOAD_XY:begin
				next_state=LOAD_INIT;
					end
			LOAD_INIT:begin
				next_state=CHECK;
					end
			CHECK:begin
				if(a_not_b)
					next_state=OPERATION;
				else
					next_state=DONE;
					end
			OPERATION:begin
				next_state=CHECK;
					end
			DONE:begin
				next_state=IDLE;
					end
			default: begin
				next_state=IDLE;
						end
		endcase //case end
	end //always end	
endmodule
