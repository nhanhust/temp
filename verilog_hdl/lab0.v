//module lab0(SW,LEDR);
//input [1:0]SW;     // add SW[0] and SW[1] are inputs
//output [1:0]LEDR;  // LED's are outputs 
//
//// instantiate a half adder.  The inputs are SW[0] (a) and SW[1] (b),
//// the outputs are LERG[0] (s, sum) and LEDR[1] (cout, carry out).
//	hadd myHalfAdder(SW[0], SW[1], LEDR[1], LEDR[0]);
//
//endmodule

//module lab0(SW,LEDR);
//input [3:0]SW;  	 // add SW[1:0] and SW[3:2] represent 2 bit numbers
//output [2:0]LEDR;  // LED's are outputs 
//
//wire cout1;
//
//// create a two bit adder, a half adder and a full adder
//	hadd myHalfAdder(SW[0], SW[2], cout1, LEDR[0]);			// Add low bits
//	fadd myFullAdder(SW[1], SW[3], cout1, LEDR[2], LEDR[1]);// Add high bits
//
//endmodule

module lab0(CLOCK_50,LEDR);
input  CLOCK_50;   // 50 MHz clock input
output [9:0]LEDR;  // LED's will represent input and output of adder

wire cout1;
wire [3:0]Q;    // output from counter and input to adder
wire [2:0]sum;  // output from adder

assign LEDR[9:6] = Q;    // output from counter and input to adder
assign LEDR[5:3] = 3'b0; // turn off these LED's
assign LEDR[2:0] = sum;  // output from adder

// Instantiate counter
   E15Counter1HzB myCounter(CLOCK_50, 4'd15, Q);  // count from 0 to 15.

// create a two bit adder, a half adder and a full adder
	hadd myHalfAdder(Q[0], Q[2], cout1, sum[0]);			// Add low bits
	fadd myFullAdder(Q[1], Q[3], cout1, sum[2], sum[1]);// Add high bits

endmodule  