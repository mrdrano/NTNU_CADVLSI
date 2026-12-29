`timescale 1ns/1ps

module tb_RNG_64;

    reg         clk;
    reg         sel;
    reg  [63:0] seed;
    wire [63:0] rng_out;

    integer fout;

    // DUT
    RNG_64 uut (
        .seed(seed),
        .clk(clk),
        .sel(sel),
        .rng_out(rng_out)
    );

    // clock: 100 ns period
    always #50 clk = ~clk;

    initial begin
        clk  = 1'b0;
        sel  = 1'b0;

        // 你的學號 11415040，末 6 碼 = 415040
        seed = 64'd415040;

        // 開啟輸出文字檔
        fout = $fopen("output_data.txt", "w");

        // 先載入 seed
        #100;
        sel = 1'b1;   // 開始 RNG 更新

        // 跑一段時間
        #2000;

        $fclose(fout);
        $stop;
    end

    // 每次 rng_out 改變時，寫到文字檔
    always @(rng_out) begin
        if (^rng_out !== 1'bx) begin
            $fwrite(fout, "%064b\n", rng_out);
        end
    end

endmodule