/********************************************************************
                      Transmisor serie
*********************************************************************/

//OBSERVACIONES  DE USO

//INPUT_EN = 0, el dispositivo no hace nada
//INPUT_EN = 1, el dispositivo transmite lo que le pasa disp_word

module transmisor_serie (
        input clk,
        input reset,
        input [15:0] disp_word,
        input input_en,
        output reg salida_serie,
        output reg output_en,
        output clk_disp
);

reg [4:0] count=5'b0000;
reg run =0 ;
reg [15:0] disp_word_mem = 0;
reg flag =0;
wire tick_disp;
clock_transmisor cl (.reset(reset), .clk(clk), .clk_disp(clk_disp));
detec_flanco negedge1 (.reset (reset), .clk(clk), .clk_disp(clk_disp), .n_egedge(tick_disp));

always@(posedge clk)begin

    if (reset ==1)begin 
        output_en <= 1'b0;
        salida_serie <= 1'b0;
        count <= 0;
        run<=0;
        flag <=0;
        disp_word_mem <= 16'hFFFF;
    end
    else if (input_en && !run && !flag) begin // aca me esta 
        flag <=1;
        disp_word_mem <= disp_word;
    end
    else if((flag||run) & tick_disp)begin
        case (count)
        0: begin salida_serie <= disp_word_mem[15];
                count <= count + 1; 
                run <=1;
                output_en <= 1'b1;
                flag <= 0;
                end
        1: begin salida_serie <= disp_word_mem[14];
                count <= count + 1; end
        2: begin salida_serie <= disp_word_mem[13];
                count <= count + 1; end
        3: begin salida_serie <= disp_word_mem[12];
                count <= count + 1; end
        4: begin salida_serie <= disp_word_mem[11];
                count <= count + 1; end
        5: begin salida_serie <= disp_word_mem[10];
                count <= count + 1; end
        6: begin salida_serie <= disp_word_mem[9];
                count <= count + 1; end
        7: begin salida_serie <= disp_word_mem[8];
                count <= count + 1; end
        8: begin salida_serie <= disp_word_mem[7];
                count <= count + 1; end
        9: begin salida_serie <= disp_word_mem[6];
                count <= count + 1; end
        10: begin salida_serie <= disp_word_mem[5];
                count <= count + 1; end
        11: begin salida_serie <= disp_word_mem[4];
                count <= count + 1; end
        12: begin salida_serie <= disp_word_mem[3];
                count <= count + 1; end
        13: begin salida_serie <= disp_word_mem[2];
                count <= count + 1; end
        14: begin salida_serie <= disp_word_mem[1];
                count <= count + 1; end
        15: begin salida_serie <= disp_word_mem[0];
                count <= count + 1; end
        16: begin count <=0; output_en <= 0; run<=0;
        end
        default: begin count <= 0;  
        run<=0;
        output_en <= 0;
        salida_serie <= 1'b0;
        end
        endcase
    end

end

endmodule