`timescale 1ns/1ps

package pixel_pkg;
  localparam int PIXEL_W    = 8;  // Every color channel is 8 bits wide
  localparam int KERNEL_LEN = 2;  // We are using a 2x2 kernel
  
  /* 
    Packed struct acts like a bundle of bits (Usually what you want for RTL/Synthesis)
    For inputs / outputs
  */
  typedef struct packed {
    logic [PIXEL_W-1:0] red;
    logic [PIXEL_W-1:0] green;
    logic [PIXEL_W-1:0] blue;
  } pixel_t;

  /* 
    Take 4 pixel colors and return a value representing the adverage of the two median values
  */
  function automatic logic [PIXEL_W-1:0] find_median_channel(
    input logic [PIXEL_W-1:0] value_0_i,
    input logic [PIXEL_W-1:0] value_1_i,
    input logic [PIXEL_W-1:0] value_2_i,
    input logic [PIXEL_W-1:0] value_3_i
  );
    
    logic [PIXEL_W-1:0] value_0;
    logic [PIXEL_W-1:0] value_1;
    logic [PIXEL_W-1:0] value_2;
    logic [PIXEL_W-1:0] value_3;
    logic [PIXEL_W-1:0] swap;
    logic [PIXEL_W:0]   median_sum;

    begin
      value_0 = value_0_i;
      value_1 = value_1_i;
      value_2 = value_2_i;
      value_3 = value_3_i;

      // TODO: Sort the color values using the swap method 
      // Value_1 and value_2 will end up being the median values
  
      for (int i = 0; i < 3; i++) begin
        if (value_0 > value_1) begin
          swap = value_0;
          value_0 = value_1;
          value_1 = swap;
        end
        if (value_1 > value_2) begin
          swap = value_1;
          value_1 = value_2;
          value_2 = swap;
        end
        if (value_2 > value_3) begin
          swap = value_2;
          value_2 = value_3;
          value_3 = swap;
        end
      end

      // TODO: Find and return the adverage of value_1 + value_2 
      // Return this value in the variable 'find_median_channel'
      // Adds 1 for rounding purposes
      median_sum = value_1 + value_2 + 1;
      find_median_channel = median_sum >> 1;  // Divides by two

    end
  endfunction

  function automatic pixel_t find_median_pixel(
    input pixel_t pixel_0_i,
    input pixel_t pixel_1_i,
    input pixel_t pixel_2_i,
    input pixel_t pixel_3_i
  );
    begin
      find_median_pixel.red = find_median_channel(
        pixel_0_i.red,
        pixel_1_i.red,
        pixel_2_i.red,
        pixel_3_i.red
      );
      find_median_pixel.green = find_median_channel(
        pixel_0_i.green,
        pixel_1_i.green,
        pixel_2_i.green,
        pixel_3_i.green
      );
      find_median_pixel.blue = find_median_channel(
        pixel_0_i.blue,
        pixel_1_i.blue,
        pixel_2_i.blue,
        pixel_3_i.blue
      );
    end
  endfunction
      

endpackage