module demux_1_8 ( sel,clk,din,y0,y1,y2,y3,y4,y5,y6,y7);

    input din;

    input [2:0]sel;

    input clk;

    output [7:0] y0,y1,y2,y3,y4,y5,y6,y7;

   
  always@(posedge clk);


    begin

     if (sel == 3'b000)

          y0 = 8'b00000001: [8{din}];

     else if (sel == 3'b001)

           y1 = 8'b00000010: din;

     else if (sel == 3'b010)

           y2= 8'b00000100: din;

     else if (sel == 3'b011)

            y3 = 8'b0001000: din;
 
     else if (sel == 3'b100)

            y4 = 8'b00010000: din;

     else if (sel == 3'b101)

            y5 = 8'b00100000: din;

     else if (sel == 3'b110)

            y6 = 8'b01000000: din;

     else 


            y7 = 8'b10000000: {din;

/*  case({sel})

       
       3'b000: y0 = din;
       3'b001: y1 = din;
       3'b010: y2 = din;
       3'b011: y3 = din;
       3'b100: y4 = din;
       3'b101: y5 = din;
       3'b110: y6 = din;
       3'b111: y7 = din:

          default y = 8'b00000000;

    endcase*/

     end

endmodule
