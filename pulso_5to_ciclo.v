
`default_nettype wire




module pulso_5to_ciclo (
  input  wire clk,
  input  wire rst,
  output wire senal
);
    reg [2:0] count = 3'd5; // si lo inicializo en cero me manda un pulso fantasma cuando arranca el programa

    always @(posedge clk) begin
        if (rst)    count <= 0;
        else if (count != 5) count <= count + 1'b1; 
        /* llega a 5 (el 6to ciclo) y no a 4 porque si lo dejo en 4, la señal queda prendida en vez de
        mandar un pulso */
    end

    assign senal = (count == 4); // de 0 a 4 hay 5 ciclos
endmodule