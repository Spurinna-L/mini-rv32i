`timescale 1ns/1ps  

module tb_alu();
    logic [31:0] a;
    logic [31:0] b;
    logic [3:0] alu_op;
    logic [31:0] result;
    logic zero ; 

    // instantiation  
    alu u_alu(.*);
    // begin simulation
    initial begin
        $dumpfile("build/tb_alu_wave.vcd");
        $dumpvars(0,tb_alu);

        // alu_op : 4'b0111 = AND
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0111;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a & b) && zero === ((a & b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a & b), zero, ((a & b) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a & b) && zero === ((a & b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a & b), zero, ((a & b) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a & b) || zero !== ((a & b) == 32'b0)) begin
                $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a & b), zero, ((a & b) == 32'b0));
            end
        end

    // alu_op : 4'b0110 = OR
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0110;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a | b) &&  zero === ((a | b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a | b), zero, ((a | b) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a | b) && zero === ((a | b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a | b), zero, ((a | b) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a | b) || zero !== ((a | b) == 32'b0)) begin
                $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a | b), zero, ((a | b) == 32'b0));
            end
        end

    // alu_op : 4'b0000 = add
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0000;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a + b) && zero === ((a + b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a + b), zero, ((a + b) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a + b) && zero === ((a + b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a + b), zero, ((a + b) == 32'b0));

        a = $signed(-32'sd3);
        b = $signed(32'd5);
        #10;
        $display("a= %0d, b= %0d, result= %0d, zero= %0d", a, b, result, zero);
        assert(result === (a + b) && zero === ((a + b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a + b), zero, ((a + b) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a + b) || zero !== ((a + b) == 32'b0)) begin
                $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a + b), zero, ((a + b) == 32'b0));
            end
        end

    // alu_op : 4'b1000 = sub
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b1000;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a - b) && zero === ((a - b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a - b), zero, ((a - b) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a - b) && zero === ((a - b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a - b), zero, ((a - b) == 32'b0));

        a = $signed(-32'sd3);
        b = $signed(-32'sd3);
        #10;
        $display("a= %0d, b= %0d, result= %0d, zero= %0d", $signed(a), $signed(b), $signed(result), zero);
        assert(result === (a - b) && zero === ((a - b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a - b), zero, ((a - b) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a - b) || zero !== ((a - b) == 32'b0)) begin
                $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a - b), zero, ((a - b) == 32'b0));
            end
        end

    // alu_op : 4'b0001 = sll
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0001;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a << b[4:0]) && zero === ((a << b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b[4:0], result, (a << b[4:0]), zero, ((a << b[4:0]) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a << b[4:0]) && zero === ((a << b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b[4:0], result, (a << b[4:0]), zero, ((a << b[4:0]) == 32'b0));

        a = $signed(-32'sd3);
        b = $signed(-32'sd3);
        #10;
        $display("a= %0d, b= %0d, result= %0d, zero= %0d", $signed(a), $signed(b), $signed(result), zero);
        assert(result === (a << b[4:0]) && zero === ((a << b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b[4:0], result, (a << b[4:0]), zero, ((a << b[4:0]) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a << b[4:0]) || zero !== ((a << b[4:0]) == 32'b0)) begin
                $error("Mismatch: a=%0b, b=%0d, result=%0b, expected=%0b, zero=%0b, expected_zero=%0b", a, b[4:0], result, (a << b[4:0]), zero, ((a << b[4:0]) == 32'b0));
            end
        end

    // alu_op : 4'b0010 = slt
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0010;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === ($signed(a) < $signed(b)) && zero === (($signed(a) < $signed(b)) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, ($signed(a) < $signed(b)), zero, (($signed(a) < $signed(b)) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === ($signed(a) < $signed(b)) && zero === (($signed(a) < $signed(b)) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, ($signed(a) < $signed(b)), zero, (($signed(a) < $signed(b)) == 32'b0));

        a = $signed(-32'sd5);
        b = $signed(-32'sd3);
        #10;
        $display("a= %0d, b= %0d, result= %0d, zero= %0d", $signed(a), $signed(b), $signed(result), zero);
        assert(result === ($signed(a) < $signed(b)) && zero === (($signed(a) < $signed(b)) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, ($signed(a) < $signed(b)), zero, (($signed(a) < $signed(b)) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== ($signed(a) < $signed(b)) || zero !== (($signed(a) < $signed(b)) == 32'b0)) begin
                $error("Mismatch: a=%0b, b=%0d, result=%0b, expected=%0b, zero=%0b, expected_zero=%0b", a, b, result, ($signed(a) < $signed(b)), zero, (($signed(a) < $signed(b)) == 32'b0));
            end
        end

    // alu_op : 4'b0100 = xor
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0100;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a ^ b) && zero === ((a ^ b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a ^ b), zero, ((a ^ b) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a ^ b) && zero === ((a ^ b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a ^ b), zero, ((a ^ b) == 32'b0));

        a = $signed(-32'sd5);
        b = $signed(-32'sd3);
        #10;
        $display("a= %0d, b= %0d, result= %0d, zero= %0d", $signed(a), $signed(b), $signed(result), zero);
        assert(result === (a ^ b) && zero === ((a ^ b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a ^ b), zero, ((a ^ b) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a ^ b) || zero !== ((a ^ b) == 32'b0)) begin
                $error("Mismatch: a=%0b, b=%0d, result=%0b, expected=%0b, zero=%0b, expected_zero=%0b", a, b, result, (a ^ b), zero, ((a ^ b) == 32'b0));
            end
        end

    // alu_op : 4'b0011 = sltu
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0011;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a < b) && zero === ((a < b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a < b), zero, ((a < b) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a < b) && zero === ((a < b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a < b), zero, ((a < b) == 32'b0));

        a = $signed(-32'sd5);
        b = $signed(32'sd3);
        #10;
        $display("a= %0d, b= %0d, result= %0d, zero= %0d", a, b, result, zero);
        assert(result === (a < b) && zero === ((a < b) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a < b), zero, ((a < b) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a < b) || zero !== ((a < b) == 32'b0)) begin
                $error("Mismatch: a=%0b, b=%0d, result=%0b, expected=%0b, zero=%0b, expected_zero=%0b", a, b, result, (a < b), zero, ((a < b) == 32'b0));
            end
        end

    // alu_op : 4'b0101 = srl
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b0101;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === (a >> b[4:0]) && zero === ((a >> b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a >> b[4:0]), zero, ((a >> b[4:0]) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert(result === (a >> b[4:0]) && zero === ((a >> b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a >> b[4:0]), zero, ((a >> b[4:0]) == 32'b0));

        a = $signed(-32'sd5);
        b = $signed(32'sd3);
        #10;
        $display("a= %b, b= %0d, result= %b, zero= %0d", a, $signed(b), result, zero);
        assert(result === (a >> b[4:0]) && zero === ((a >> b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, (a >> b[4:0]), zero, ((a >> b[4:0]) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if (result !== (a >> b[4:0]) || zero !== ((a >> b[4:0]) == 32'b0)) begin
                $error("Mismatch: a=%0b, b=%0d, result=%0b, expected=%0b, zero=%0b, expected_zero=%0b", a, b, result, (a >> b[4:0]), zero, ((a >> b[4:0]) == 32'b0));
            end
        end

    // alu_op : 4'b1101 = sra
        
        a = 32'b0;
        b = 32'b0;
        alu_op = 4'b1101;
        #10;

        a = 32'b1; b = 32'b1;
        #10;
        assert(result === ($signed(a) >>> b[4:0]) && zero === (($signed(a) >>> b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, ($signed(a) >>> b[4:0]), zero, (($signed(a) >>> b[4:0]) == 32'b0));

        a = 32'hFFFF_FFFF;
        b = 32'hFFFF_FFFF;
        #10;
        assert($signed(result) === ($signed(a) >>> b[4:0]) && zero === (($signed(a) >>> b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, ($signed(a) >>> b[4:0]), zero, (($signed(a) >>> b[4:0]) == 32'b0));

        a = $signed(-32'sd5);
        b = $signed(32'sd3);
        #10;
        $display("a= %b, b= %0d, result= %b, zero= %0d", a, $signed(b), result, zero);
        assert($signed(result) === ($signed(a) >>> b[4:0]) && zero === (($signed(a) >>> b[4:0]) == 32'b0))
        else $error("Mismatch: a=%0d, b=%0d, result=%0d, expected=%0d, zero=%0d, expected_zero=%0d", a, b, result, ($signed(a) >>> b[4:0]), zero, (($signed(a) >>> b[4:0]) == 32'b0));

        for (int i = 0; i < 1000; i++) begin
            a = $urandom;
            b = $urandom;
            #10;
            if ($signed(result) !== ($signed(a) >>> b[4:0]) || zero !== (($signed(a) >>> b[4:0]) == 32'b0)) begin
                $error("Mismatch: a=%0b, b=%0d, result=%0b, expected=%0b, zero=%0b, expected_zero=%0b", a, b[4:0], result, ($signed(a) >>> b[4:0]), zero, (($signed(a) >>> b[4:0]) == 32'b0));
            end
        end

    // defaut case for alu_op
        a = $urandom;
        b = $urandom;
        alu_op = 4'b1111;
        #10;
        $display("Default case: a=%0b, b=%0b, result=%0b, zero=%0b", a, b, result, zero);

    $finish;
    end
endmodule
