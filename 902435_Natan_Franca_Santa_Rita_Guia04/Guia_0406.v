/*
 Guia_0406.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// TRUTH TABLE
// --------------------

// ---------------------
// -- expression 
// ---------------------


module q06 (output s, output s_sop, output s_simp, input X, Y, Z);
    assign s = (X | ~Y | ~Z) & (~X | ~Y | ~Z);
    assign s_sop = (~X & ~Y & ~Z) | (~X & ~Y & Z) | (~X & Y & ~Z) | (X & ~Y & ~Z) | (X & ~Y & Z) | (X & Y & ~Z);
    assign s_simp = (~Y | ~Z);
endmodule // q06

// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, z;
    wire s, s_sop, s_simp;

    // instancias
    q06 Q06 (s, s_sop, s_simp, x, y, z);
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx ;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0406 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression");

                                    
        $display("\n6.)(X + Y' + Z) .  (X' + Y' + Z')  ");
        $display("X Y Z =   S  | SoP | S_Simp");
        $monitor("%b %b %b =   %b  |  %b  |  %b   ", x, y, z, s, s_sop, s_simp);
        
        
        #1 x=0; y=0; z=0;
        #1 x=0; y=0; z=1;
        #1 x=0; y=1; z=0;       
        #1 x=0; y=1; z=1;
        #1 x=1; y=0; z=0;
        #1 x=1; y=0; z=1;
        #1 x=1; y=1; z=0;
        #1 x=1; y=1; z=1;
        
       
    end

endmodule




// TESTE E RESULTADO
// GUIA_0406 - Exercicio 06

/*
Guia_0406 - Natan Franca Santa Rita - 902435
Test boolean expression

6.)(X + Y' + Z) .  (X' + Y' + Z')
X Y Z =   S  | SoP | S_Simp
x x x =   x  |  x  |  x
0 0 0 =   1  |  1  |  1
0 0 1 =   1  |  1  |  1
0 1 0 =   1  |  1  |  1
0 1 1 =   0  |  0  |  0
1 0 0 =   1  |  1  |  1
1 0 1 =   1  |  1  |  1
1 1 0 =   1  |  1  |  1
1 1 1 =   0  |  0  |  0
*/