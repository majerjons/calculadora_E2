//Autor: Solar Grillo, Lucas (LSG).

/*
A partir de la coordenada fisica me indica cual tecla esta presionada. 
Entrada: tecla_apretada[15:0], pulsos de 1 ciclo (salida del detector_flanco). Bit = 4*columna + fila.

          col0  col1  col2  col3
  fila0:   1     2     3     A        (fila0 = gpio_2,  col0 = gpio_48)
  fila1:   4     5     6     B
  fila2:   7     8     9     C
  fila3:   *     0     #     D

Asignacion de operadores
  A = suma, B = resta, D = igual, C = clear

Los operadores duran 1 ciclo, en cambio "digito" se retiene hasta el siguiente digito para que 
la FSM pueda activar op1_en/op2_en un ciclo despues del pulso y el registro de entrada vea bien
el valor/digito.

Cuando se ingresa un nuevo dígito, se manda un pulso por "operador_digito" y "digito" recién toma
el valor ingresado en el ciclo siguiente al del pulso de "operador_digito"!!

///////////////////////////////////////////////////////////////////////////////////////////////////
Con dos teclas en el mismo ciclo se da prioridad al digito mas bajo. (esto es un parche temporal)
///////////////////////////////////////////////////////////////////////////////////////////////////
*/

module decoder_teclado (
    input  wire        HFOSC,
    input  wire        rst,
    input  wire [15:0] tecla_apretada,
    output wire        operador_suma,
    output wire        operador_resta,
    output wire        operador_clear,
    output wire        operador_igual,
    output wire        operador_digito,
    output reg  [3:0]  digito
);

    // Mapeo de dígitos según Bit = 4*columna + fila (sin incluir [3]='*' ni [11]='#')
    wire hay_digito = tecla_apretada[0] | tecla_apretada[1] | tecla_apretada[2]  |
                      tecla_apretada[4] | tecla_apretada[5] | tecla_apretada[6]  |
                      tecla_apretada[7] | tecla_apretada[8] | tecla_apretada[9]  |
                      tecla_apretada[10];

    // Pulso de 1 ciclo para dígito (priorizando menor índice)
    reg operador_digito_r;
    assign operador_digito = operador_digito_r;

    always @(posedge HFOSC) begin
        if (rst) begin
            operador_digito_r <= 1'b0;
            digito            <= 4'd0;
        end else if (hay_digito) begin
            operador_digito_r <= 1'b1;
            if      (tecla_apretada[0])  digito <= 4'd1;
            else if (tecla_apretada[1])  digito <= 4'd4;
            else if (tecla_apretada[2])  digito <= 4'd7;
            else if (tecla_apretada[4])  digito <= 4'd2;
            else if (tecla_apretada[5])  digito <= 4'd5;
            else if (tecla_apretada[6])  digito <= 4'd8;
            else if (tecla_apretada[7])  digito <= 4'd0;
            else if (tecla_apretada[8])  digito <= 4'd3;
            else if (tecla_apretada[9])  digito <= 4'd6;
            else                         digito <= 4'd9; // tecla_apretada[10]
        end else begin
            operador_digito_r <= 1'b0;
        end
    end

    // Operadores con prioridad por menor índice (12 > 13 > 14 > 15) y sin disparar junto con dígito
    reg operador_suma_r;
    reg operador_resta_r;
    reg operador_clear_r;
    reg operador_igual_r;

    assign operador_suma  = operador_suma_r;
    assign operador_resta = operador_resta_r;
    assign operador_clear = operador_clear_r;
    assign operador_igual = operador_igual_r;

    always @(posedge HFOSC) begin
        if (rst) begin
            operador_suma_r  <= 1'b0;
            operador_resta_r <= 1'b0;
            operador_clear_r <= 1'b0;
            operador_igual_r <= 1'b0;
        end else if (tecla_apretada[12] | tecla_apretada[13] | tecla_apretada[14] | tecla_apretada[15]) begin
            if      (!hay_digito && !operador_digito_r && tecla_apretada[12]) operador_suma_r  <= 1'b1; // A
            else if (!hay_digito && !operador_digito_r && tecla_apretada[13]) operador_resta_r <= 1'b1; // B
            else if (!hay_digito && !operador_digito_r && tecla_apretada[14]) operador_clear_r <= 1'b1; // C
            else if (!hay_digito && !operador_digito_r && tecla_apretada[15]) operador_igual_r <= 1'b1; // D
        end
        else begin
            operador_suma_r  <= 1'b0;
            operador_resta_r <= 1'b0;
            operador_clear_r <= 1'b0;
            operador_igual_r <= 1'b0;
        end
    end

endmodule
