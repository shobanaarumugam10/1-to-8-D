module demux_1_8_tb();

   reg din;

   reg clk;

   reg[2:0] sel;

 wire y0,y1,y2,y3,y4,y5,y6,y7;


  demux_1_8 dut(.sel(sel),
		.din(din),
                .clk(clk),
                .y0(y0),
                .y1(y1),
                .y2(y2),
                .y3(y3),
                .y4(y4),
                .y5(y5),
                .y6(y6),
                .y7(y7));

   initial

       clk = 1;

     always #5 clk = ~clk;

   initial

      begin

        sel = 3'b000; din = 0; #10; 
	sel = 3'b001; din = 1; #10; 
	sel = 3'b010; din = 0; #10;
	sel = 3'b011; din = 1; #10; 
        sel = 3'b100; din = 0; #10;
        sel = 3'b101; din = 1; #10;
        sel = 3'b110; din = 0; #10;
        sel = 3'b111; din = 1; #10;	

      $finish;
	
       end

endmodule
