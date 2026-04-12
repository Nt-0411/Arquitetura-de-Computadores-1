// -------------------------
// Guia_0703 - GATES
// Nome: Natan Franca Santa Rita
// Matricula: 902435
// -------------------------

// -------------------------
// multiplexer
// -------------------------
module mux (output s, 
            input a, 
            input b, 
            input select);
    // definir dados locais
    wire not_select;
    wire sa;
    wire sb;

    // descrever por portas
    not NOT1 (not_select, select);
    and AND1 (sa, a, not_select);
    and AND2 (sb, b, select);
    or  OR1  (s, sa, sb);
endmodule // mux

// -------------------------
// lu_03
// -------------------------
module lu_03 (output s, 
              input a, 
              input b, 
              input sel_porta, 
              input sel_grupo);
    // definir dados locais
    wire w_and;
    wire w_nand;
    wire w_or;
    wire w_nor;
    
    wire out_and_nand;
    wire out_or_nor;

    // descrever por portas
    and  AND1  (w_and, a, b);
    nand NAND1 (w_nand, a, b);
    or   OR1   (w_or, a, b);
    nor  NOR1  (w_nor, a, b);

    mux MUX_AND_NAND (out_and_nand, w_and, w_nand, sel_porta);
    mux MUX_OR_NOR   (out_or_nor, w_or, w_nor, sel_porta);
    mux MUX_FINAL    (s, out_or_nor, out_and_nand, sel_grupo);

endmodule // lu_03

// -------------------------
// test_lu_03
// -------------------------
module test_lu_03;
    // definir dados
    reg x;
    reg y;
    reg s_porta;
    reg s_grupo;
    wire z;

    // instancia do modulo
    lu_03 LU1 (z, x, y, s_porta, s_grupo);

    // parte principal
    initial
    begin: main
        $display("Guia_0703 - Natan Franca Santa Rita - 902435"); 
        $display("Test LU's module (AND, NAND, OR, NOR)"); 
        $display("Grupo: 0=OR/NOR, 1=AND/NAND | Porta: 0=Normal, 1=Invertida\n"); 
        
        // Cabecalho na mesma ordem do Logisim
        $display("   x    y  s_p  s_g    z"); 

        // Testando todas as 16 combinacoes em ordem binaria pura (0000 ate 1111)
        x = 1'b0; y = 1'b0; s_porta = 1'b0; s_grupo = 1'b0;
        #1 $monitor("%4b %4b %4b %4b %4b", x, y, s_porta, s_grupo, z); 
        
        #1 s_grupo = 1'b1;
        #1 s_porta = 1'b1; s_grupo = 1'b0;
        #1 s_grupo = 1'b1;
        
        #1 x = 1'b0; y = 1'b1; s_porta = 1'b0; s_grupo = 1'b0;
        #1 s_grupo = 1'b1;
        #1 s_porta = 1'b1; s_grupo = 1'b0;
        #1 s_grupo = 1'b1;
        
        #1 x = 1'b1; y = 1'b0; s_porta = 1'b0; s_grupo = 1'b0;
        #1 s_grupo = 1'b1;
        #1 s_porta = 1'b1; s_grupo = 1'b0;
        #1 s_grupo = 1'b1;
        
        #1 x = 1'b1; y = 1'b1; s_porta = 1'b0; s_grupo = 1'b0;
        #1 s_grupo = 1'b1;
        #1 s_porta = 1'b1; s_grupo = 1'b0;
        #1 s_grupo = 1'b1;

    end // main
endmodule // test_lu_03

//TESTE E RESULTADOS

/*
Guia_0703 - Natan Franca Santa Rita - 902435
Test LU's module (AND, NAND, OR, NOR)
Grupo: 0=OR/NOR, 1=AND/NAND | Porta: 0=Normal, 1=Invertida

   x    y  s_p  s_g    z
   0    0    0    0    0
   0    0    0    1    0
   0    0    1    0    1
   0    0    1    1    1
   0    1    0    0    1
   0    1    0    1    0
   0    1    1    0    0
   0    1    1    1    1
   1    0    0    0    1
   1    0    0    1    0
   1    0    1    0    0
   1    0    1    1    1
   1    1    0    0    1
   1    1    0    1    1
   1    1    1    0    0
   1    1    1    1    0
*/