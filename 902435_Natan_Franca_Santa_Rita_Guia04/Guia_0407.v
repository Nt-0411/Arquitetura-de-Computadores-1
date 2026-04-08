/*
 Guia_0407.v
 902435 - Natan Franca Santa Rita
*/

// ---------------------
// TRUTH TABLE
// --------------------

// ---------------------
// -- expression 
// ---------------------


module q07 (output s, output s_sop, output s_simp, input X, Y, Z);
    assign s = (X & ~Y & ~Z) | (~X & ~Y & Z);
    assign s_sop
 = (X | Y | Z) & (X | ~Y | Z) & (X | ~Y | ~Z) & (~X | Y | ~Z) & (~X | ~Y | Z) & (~X | ~Y | ~Z);
    assign s_simp = ~Y & (X | Z) & (~X | ~Z);
endmodule // q07

// ---------------------
// -- test_module
// ---------------------
module test_module;
    reg x, y, z;
    wire s, s_sop, s_simp;

    // instancias
    q07 Q07 (s, s_sop, s_simp, x, y, z);
    // valores iniciais
    initial begin: start
        x=1'bx; y=1'bx; z=1'bx ;
    end
    
    // parte principal
    initial begin: main
        // identificacao
        $display("Guia_0407 - Natan Franca Santa Rita - 902435");
        $display("Test boolean expression");

                                    
        $display("\n7.)(x . ~y . ~z) + (~x . ~y . z) ");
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
// GUIA_0407 - Exercicio 07

/*
Guia_0407 - Natan Franca Santa Rita - 902435
Test boolean expression

7.)(x . ~y . ~z) + (~x . ~y . z)
X Y Z =   S  | SoP | S_Simp
x x x =   x  |  x  |  x
0 0 0 =   0  |  0  |  0
0 0 1 =   1  |  1  |  1
0 1 0 =   0  |  0  |  0
0 1 1 =   0  |  0  |  0
1 0 0 =   1  |  1  |  1
1 0 1 =   0  |  0  |  0
1 1 0 =   0  |  0  |  0
1 1 1 =   0  |  0  |  0
*/