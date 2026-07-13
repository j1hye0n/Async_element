`include "defs.v"

module  fibonacci_tb;
// DUT Signals & Instantiate
wire[`DATA_WIDTH-1:0] o_RESULT;
wire o_req;
reg i_rstn;
reg i_ack;
reg i_start;

fibonacci
u_fibonacci
(
	.o_RESULT
	(o_RESULT ),
	.o_req
	(o_req ),
	.i_rstn
	(i_rstn ),
	.i_ack
	(i_ack ),
	.i_start
	(i_start ));

// TASKs
reg[8*32-1:0] task_state;

task init;
	begin
	task_state= "Init";
	i_rstn=0;
	i_start=0;
	i_ack=1;
//#1 i_rstn = 0;
end
endtask

task ready;
	begin
	#100;
	task_state= "Ready";
	i_rstn=1;
end
endtask

task start;
	begin
	#100;
	task_state= "Start";
	i_start=1;
end
endtask

always #(5) i_ack = o_req;

// Test Stimulus
integer i, j;

initial begin
init();
ready();
start();
#1000;
$finish;

end
endmodule
