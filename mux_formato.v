/********************************************************************
            Mux_formato
*********************************************************************/
module mux_formato (
        input clk,
        input  [15:0] op1,
        input [15:0]op2,
        input [15:0]res,
        input [1:0] estado,
        input [1:0]cantidad,
        output wire [15:0] display_word
);

reg [15:0]disp;


// FLIPEO DE BITS INTERNOS PARA CUMPLIR CON EL FORMATO
formateador flip1 (.clk(clk), .a(disp), .num_format(display_word), .cantidad(cantidad));

always @(*) begin //apagar displays no usados
        case(estado)//MUX
                2'b00: disp = op1;
                2'b01: disp = op2;
                2'b10: disp = res;
                default: disp = 16'hFFFF;
        endcase
end

endmodule

/*
cantidad                digitos que se ven              resultado
2'b00                   1                               F F F d0
2'b01                   2                               F F d1 d0
2'b10                   3                               F d2 d1 d0
2'b11                   4                               d3 d2 d1 d0
*/
