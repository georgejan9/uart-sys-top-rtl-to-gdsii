`timescale 1ns / 1ps

module SYS_TOP_tb;

    // System Signals
    reg         RX_IN;
    reg         REF_CLK;
    reg         RST;
    reg         UART_CLK;
    wire        TX_OUT;
    wire        PARITY_ERROR;
    wire        STOP_ERROR;

    // Clock Periods
    parameter REF_CLK_PERIOD  = 20;       // 50 MHz (20 ns)
    parameter UART_CLK_PERIOD = 271.267;  // 3.6864 MHz (~271.267 ns)
    
    // UART Transmission Parameters (Default: Prescale 32, Div 32)
    // 1 UART Bit Period = 32 * UART_CLK_PERIOD ≈ 8680.544 ns (115.2 kbps)
    real BIT_PERIOD = 32.0 * UART_CLK_PERIOD;

    // Test Bench Tracking
    integer pass_count = 0;
    integer fail_count = 0;
    
    // UART Frame Commands
    localparam [7:0] WR_CMD       = 8'hAA;
    localparam [7:0] RD_CMD       = 8'hBB;
    localparam [7:0] ALU_W_OP_CMD = 8'hCC;
    localparam [7:0] ALU_W_NOP_CMD= 8'hDD;

    // Instantiate Unit Under Test (UUT)
    SYS_TOP UUT (
        .RX_IN(RX_IN),
        .REF_CLK(REF_CLK),
        .RST(RST),
        .UART_CLK(UART_CLK),
        .TX_OUT(TX_OUT),
        .PARITY_ERROR(PARITY_ERROR),
        .STOP_ERROR(STOP_ERROR)
    );

    // ----------------------------------------------------------------
    // Clock Generation
    // ----------------------------------------------------------------
    always #(REF_CLK_PERIOD / 2.0)  REF_CLK  = ~REF_CLK;
    always #(UART_CLK_PERIOD / 2.0) UART_CLK = ~UART_CLK;

    // ----------------------------------------------------------------
    // Task: Send UART Byte (Master -> SYS_TOP)
    // ----------------------------------------------------------------
    task send_uart_byte;
        input [7:0] data;
        input       par_en;   // 1 = parity enabled, 0 = no parity
        input       par_typ;  // 0 = even, 1 = odd
        integer i;
        reg parity_bit;
        begin
            // Compute Parity
            if (par_typ)
                parity_bit = ~(^data); // Odd parity
            else
                parity_bit = (^data);  // Even parity

            // Start Bit (Low)
            RX_IN = 1'b0;
            #(BIT_PERIOD);

            // 8 Data Bits (LSB first)
            for (i = 0; i < 8; i = i + 1) begin
                RX_IN = data[i];
                #(BIT_PERIOD);
            end

            // Parity Bit (if enabled)
            if (par_en) begin
                RX_IN = parity_bit;
                #(BIT_PERIOD);
            end

            // Stop Bit (High)
            RX_IN = 1'b1;
            #(BIT_PERIOD);
            
            // Short guard time between bytes
            #(BIT_PERIOD * 0.5);
        end
    endtask

    // ----------------------------------------------------------------
    // Task: Receive & Check UART Byte (SYS_TOP -> Master)
    // ----------------------------------------------------------------
    task read_uart_byte;
        input  [7:0] expected_data;
        input        par_en;
        input        par_typ;
        output [7:0] rx_data;
        output       success;
        integer i;
        reg parity_bit, expected_parity;
        begin
            success = 1'b1;
            rx_data = 8'h00;

            // Wait for Start Bit (falling edge of TX_OUT)
            @(negedge TX_OUT);
            
            // Wait to center of Start Bit
            #(BIT_PERIOD / 2.0);
            if (TX_OUT != 1'b0) begin
                $display("[ERROR] Start bit mismatch!");
                success = 1'b0;
            end

            // Sample 8 Data Bits
            for (i = 0; i < 8; i = i + 1) begin
                #(BIT_PERIOD);
                rx_data[i] = TX_OUT;
            end

            // Sample Parity Bit if enabled
            if (par_en) begin
                #(BIT_PERIOD);
                parity_bit = TX_OUT;
                expected_parity = (par_typ) ? ~(^rx_data) : (^rx_data);
                if (parity_bit != expected_parity) begin
                    $display("[ERROR] Parity error! Received: %b, Expected: %b", parity_bit, expected_parity);
                    success = 1'b0;
                end
            end

            // Sample Stop Bit
            #(BIT_PERIOD);
            if (TX_OUT != 1'b1) begin
                $display("[ERROR] Stop bit missing!");
                success = 1'b0;
            end

            // Final comparison
            if (rx_data === expected_data && success) begin
                $display("[PASS] Received Data: 0x%02H (Dec: %0d)", rx_data, rx_data);
                pass_count = pass_count + 1;
            end else begin
                $display("[FAIL] Received Data: 0x%02H (Dec: %0d) | Expected: 0x%02H (Dec: %0d)", 
                         rx_data, rx_data, expected_data, expected_data);
                fail_count = fail_count + 1;
            end
        end
    endtask

    // ----------------------------------------------------------------
    // Main Test Stimulus
    // ----------------------------------------------------------------
    reg [7:0] rx_byte1, rx_byte2;
    reg status1, status2;

    initial begin
        // Initialize Signals
        REF_CLK  = 1'b0;
        UART_CLK = 1'b0;
        RST      = 1'b1;
        RX_IN    = 1'b1;

        $display("==========================================================");
        $display("          SYS_TOP POWERFUL SELF-CHECKING TESTBENCH        ");
        $display("==========================================================");

        // Reset System
        $display("[STATUS] Resetting System...");
        #100;
        RST = 1'b0;
        #200;
        RST = 1'b1;
        #(BIT_PERIOD * 2);

        // ------------------------------------------------------------
        // TEST 1: Register File Write and Read Operation
        // Write 0x55 to RegFile Address 0x04, then Read back
        // ------------------------------------------------------------
        $display("\n---> TEST 1: Register File Write & Read (Address 0x04, Data 0x55)");
        
        // Send Write Command (0xAA -> 0x04 -> 0x55)
        send_uart_byte(WR_CMD, 1'b1, 1'b0);
        send_uart_byte(8'h04, 1'b1, 1'b0);
        send_uart_byte(8'h55, 1'b1, 1'b0);
        
        #(BIT_PERIOD * 2);

        // Send Read Command (0xBB -> 0x04) and read response concurrently
        fork
            begin
                send_uart_byte(RD_CMD, 1'b1, 1'b0);
                send_uart_byte(8'h04, 1'b1, 1'b0);
            end
            begin
                read_uart_byte(8'h55, 1'b1, 1'b0, rx_byte1, status1);
            end
        join
        #(BIT_PERIOD * 5);

        // ------------------------------------------------------------
        // TEST 2: ALU Operation with Operands (Addition: 20 + 10 = 30)
        // Send 0xCC -> OpA (20) -> OpB (10) -> FUN (0x00)
        // Expected Output: 2 Bytes (LSB=0x16, MSB=0x00)
        // ------------------------------------------------------------
        $display("\n---> TEST 2: ALU Operation with Operands (Addition: 20 + 10 = 30)");
        
        fork
            begin
                send_uart_byte(ALU_W_OP_CMD, 1'b1, 1'b0); // Frame 0
                send_uart_byte(8'd20,        1'b1, 1'b0); // Frame 1: Op A
                send_uart_byte(8'd10,        1'b1, 1'b0); // Frame 2: Op B
                send_uart_byte(8'h00,        1'b1, 1'b0); // Frame 3: Addition
            end
            begin
                $display("Reading Byte 1 (LSB)...");
                read_uart_byte(8'd30, 1'b1, 1'b0, rx_byte1, status1);
                $display("Reading Byte 2 (MSB)...");
                read_uart_byte(8'd0,  1'b1, 1'b0, rx_byte2, status2);
            end
        join

        #(BIT_PERIOD * 5);

        // ------------------------------------------------------------
        // TEST 3: ALU Operation with Operands (Multiplication: 250 * 10 = 2500 -> 0x09C4)
        // Send 0xCC -> OpA (250) -> OpB (10) -> FUN (0x02)
        // Expected Output: 2 Bytes (LSB=0xC4, MSB=0x09)
        // ------------------------------------------------------------
        $display("\n---> TEST 3: ALU Operation with Operands (Multiplication: 250 * 10 = 2500)");
        
        fork
            begin
                send_uart_byte(ALU_W_OP_CMD, 1'b1, 1'b0); // Frame 0
                send_uart_byte(8'd250,       1'b1, 1'b0); // Frame 1: Op A (250)
                send_uart_byte(8'd10,        1'b1, 1'b0); // Frame 2: Op B (10)
                send_uart_byte(8'h02,        1'b1, 1'b0); // Frame 3: Multiplication
            end
            begin
                $display("Reading Byte 1 (LSB = 0xC4)...");
                read_uart_byte(8'hC4, 1'b1, 1'b0, rx_byte1, status1);
                $display("Reading Byte 2 (MSB = 0x09)...");
                read_uart_byte(8'h09, 1'b1, 1'b0, rx_byte2, status2);
            end
        join

        #(BIT_PERIOD * 5);

        // ------------------------------------------------------------
        // TEST 4: ALU Operation with No Operands (Subtraction on existing operands: 250 - 10 = 240 -> 0x00F0)
        // Send 0xDD -> FUN (0x01: Subtraction)
        // Expected Output: 2 Bytes (LSB=0xF0, MSB=0x00)
        // ------------------------------------------------------------
        $display("\n---> TEST 4: ALU Operation No Operands (Subtraction: 250 - 10 = 240)");
        
        fork
            begin
                send_uart_byte(ALU_W_NOP_CMD, 1'b1, 1'b0); // Frame 0
                send_uart_byte(8'h01,         1'b1, 1'b0); // Frame 1: Subtraction
            end
            begin
                $display("Reading Byte 1 (LSB = 0xF0)...");
                read_uart_byte(8'hF0, 1'b1, 1'b0, rx_byte1, status1);
                $display("Reading Byte 2 (MSB = 0x00)...");
                read_uart_byte(8'h00, 1'b1, 1'b0, rx_byte2, status2);
            end
        join

        #(BIT_PERIOD * 5);

        // ------------------------------------------------------------
        // TEST 5: ALU Operation Shift Right (250 >> 1 = 125 -> 0x007D)
        // Send 0xDD -> FUN (0x0D: Shift Right)
        // Expected Output: 2 Bytes (LSB=0x7D, MSB=0x00)
        // ------------------------------------------------------------
        $display("\n---> TEST 5: ALU Shift Right (250 >> 1 = 125)");
        
        fork
            begin
                send_uart_byte(ALU_W_NOP_CMD, 1'b1, 1'b0); // Frame 0
                send_uart_byte(8'h0D,         1'b1, 1'b0); // Frame 1: Shift Right (4'b1101)
            end
            begin
                $display("Reading Byte 1 (LSB = 0x7D)...");
                read_uart_byte(8'h7D, 1'b1, 1'b0, rx_byte1, status1);
                $display("Reading Byte 2 (MSB = 0x00)...");
                read_uart_byte(8'h00, 1'b1, 1'b0, rx_byte2, status2);
            end
        join

        #(BIT_PERIOD * 10);

        // ------------------------------------------------------------
        // FINAL SUMMARY REPORT
        // ------------------------------------------------------------
        $display("\n==========================================================");
        $display("                   SIMULATION SUMMARY                     ");
        $display("==========================================================");
        $display(" TOTAL TESTS PASSED : %0d", pass_count);
        $display(" TOTAL TESTS FAILED : %0d", fail_count);
        if (fail_count == 0) begin
            $display(" RESULT: >>> ALL TESTS PASSED SUCCESSFULLY! <<<");
        end else begin
            $display(" RESULT: >>> SIMULATION FAILED WITH %0d ERRORS! <<<", fail_count);
        end
        $display("==========================================================");

        $finish;
    end

endmodule
