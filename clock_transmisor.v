/********************************************************************
                      Clock_transmisor
*********************************************************************/


// Crea un clock de 10Khz

/*
12 MHz --> 599, 5999
6 MHz --> 299, 2999
*/
module clock_transmisor (input reset, input clk, output clk_disp);

reg [14:0]cont =0;
reg clkint =0;
assign clk_disp = clkint;

always @(posedge clk) begin

        if(reset==1)begin
        cont <= 0;
        clkint <=0;
        end
        else if (cont == 299)begin  
        // 599 --> 10k
        // 5999 --> 1k
        cont <= 0;
        clkint <=~ clkint;
        end
        else begin
        cont <= cont + 1;
        end
end


endmodule