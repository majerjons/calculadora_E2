/********************************************************************
                      Detector de flancos
*********************************************************************/

module detec_flanco (input reset, input clk, input clk_disp, output n_egedge);

reg var_1 =0;
reg var_2 =0;

reg result =0;
assign n_egedge = result;

always @(posedge clk)begin

if(reset == 1)begin

 var_1 <= 0;
 var_2<=0;
 result <=0;
end
else begin

var_1 <= clk_disp;
var_2 <= var_1;

result <= (var_1 ^ var_2) & (var_2 == 1);
end 

end


endmodule
