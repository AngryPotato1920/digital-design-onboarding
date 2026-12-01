`timescale 1ns/1ps

import pixel_pkg::*;

module filter_tb;

  logic   clk;
  logic   rst;
  logic   start_i;
  logic   pixel_valid_i;
  pixel_t pixel_i;

  logic   done_o;
  logic   pixel_valid_o;
  pixel_t pixel_o;

  int input_file;
  int output_file;
  int count;
  int red;
  int green;
  int blue;
  int scan;
  string header;


  median_filter #(
    .IMAGE_LEN    (4),
    .IMAGE_HEIGHT (4)
  ) dut (
    .clk           (clk),
    .rst           (rst),
    .start_i       (start_i),
    .pixel_valid_i (pixel_valid_i),
    .pixel_i       (pixel_i),
    .done_o        (done_o),
    .pixel_valid_o (pixel_valid_o),
    .pixel_o       (pixel_o)
  );

  always begin
    #5 clk = !clk;
  end

  initial begin
    clk = 1'b0;
    rst = 1'b1;
    start_i = 1'b0;
    pixel_valid_i = 1'b0;
    pixel_i = '0;

    input_file = $fopen("./week2/median_pixel_filter/tb/test_vectors/input_pixels.csv", "r");
    output_file = $fopen("./week2/median_pixel_filter/tb/output.csv", "w");
    $fdisplay(output_file, "red,green,blue");
    void'($fgets(header, input_file));

    @(posedge clk);
    #1;
    rst = 1'b0;
    start_i = 1'b1;
    @(posedge clk);
    #1;
    start_i = 1'b0;

    for (int i = 0; i < 16; i++) begin
      scan = $fscanf(input_file, "%d,%d,%d\n", red, green, blue);
      pixel_valid_i = 1'b1;
      pixel_i.red   = red[7:0];
      pixel_i.green = green[7:0];
      pixel_i.blue  = blue[7:0];
      @(posedge clk);
      #1;
      if (pixel_valid_o) begin
        $fdisplay(output_file, "%0d,%0d,%0d", pixel_o.red, pixel_o.green, pixel_o.blue);
      end
    end

    pixel_valid_i = 1'b0;

    for (int wait_cyc = 0; wait_cyc < 32 && !done_o; wait_cyc++) begin
      @(posedge clk);
      #1;
      if (pixel_valid_o) begin
        $fdisplay(output_file, "%0d,%0d,%0d", pixel_o.red, pixel_o.green, pixel_o.blue);
      end
    end

    $fclose(input_file);
    $fclose(output_file);
    $finish;
  end

endmodule