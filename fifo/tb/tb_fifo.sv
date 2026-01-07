module tb;

  // Inputs
  logic [7:0] w_data;
  logic wr, rd;
  logic clk, rst_n;

  // Outputs
  logic [7:0] r_data;
  logic empty, full;

  // Instantiate the FIFO module
  fifo fifo_inst (
    .w_data(w_data),
    .wr(wr),
    .rd(rd),
    .clk(clk),
    .reset(rst_n),
    .r_data(r_data),
    .empty(empty),
    .full(full)
  );

  // Clock Generation
  always #5 clk = ~clk; // Clock period of 10 time units
  
  // Initial Block for Test Sequence
  initial begin
    //$dumpfile("dump.vcd"); 
    //$dumpvars;
    // Initialize inputs
    clk = 0;
    rst_n = 0;  // Reset is active low
    wr = 0;
    rd = 0;
    w_data = 8'b00000000;
    
    // Apply reset
    #10;
    rst_n = 1;
    #10;
    
    // Test 1: Write some data to FIFO and read it
    // Write 8 different values to FIFO
    wr = 1;
    w_data = 8'b00000001;
    #10;
    w_data = 8'b00000010;
    #10;
    w_data = 8'b00000011;
    #10;
    w_data = 8'b00000100;
    #10;
    w_data = 8'b00000101;
    #10;
    w_data = 8'b00000110;
    #10;
    w_data = 8'b00000111;
    #10;
    w_data = 8'b00001000;
    #10;

    // Now try to read
    wr = 0;
    rd = 1;
    #10;
    $display("Read data: %b", r_data); // Should read 1st value (00000001)

    // Test 2: Write when FIFO is full
    wr = 1;
    w_data = 8'b11111111;
    #10; // FIFO should be full now, wr_en = 0 and cannot write

    // Test 3: Read when FIFO is empty
    rd = 1; // Now FIFO is empty, so it should not read anything
    #10;
    $display("Read data (should be empty): %b", r_data); // Should not change as FIFO is empty
    
    // Test 4: Fill the FIFO again
    wr = 0;
    w_data = 8'b00000001;
    #10;
    w_data = 8'b00000010;
    #10;
    w_data = 8'b00000011;
    #10;
    w_data = 8'b00000100;
    #10;
    w_data = 8'b00000101;
    #10;
    w_data = 8'b00000110;
    #10;
    w_data = 8'b00000111;
    #10;
    w_data = 8'b00001000;
    #10;

    // FIFO is now full, try writing again
    w_data = 8'b11110000;
    #10;  // FIFO is full, no more writing possible
    wr = 0;

    // Test 5: Reading all data
    rd = 1;
    #10; // Read 1st value (00000001)
    $display("Read data: %b", r_data);
    #10; // Read 2nd value (00000010)
    $display("Read data: %b", r_data);
    #10; // Read 3rd value (00000011)
    $display("Read data: %b", r_data);
    #10; // Read 4th value (00000100)
    $display("Read data: %b", r_data);
    #10; // Read 5th value (00000101)
    $display("Read data: %b", r_data);
    #10; // Read 6th value (00000110)
    $display("Read data: %b", r_data);
    #10; // Read 7th value (00000111)
    $display("Read data: %b", r_data);
    #10; // Read 8th value (00001000)
    $display("Read data: %b", r_data);
    
    // Test 6: Check FIFO empty condition
    rd = 0; // Stop reading
    #10;
    $display("FIFO is empty: %b", empty); // Should be 1
    $display("FIFO is full: %b", full);   // Should be 0

    $finish; // End of simulation
  end

endmodule
