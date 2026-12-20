
`timescale 1ns/1ps

module tb_sys_top;

real UP = 271.2673611;
reg REF_CLK = 0, UART_CLK = 0, RST = 0, RX_IN = 1;
wire TX_OUT, PE, SE;
// VCD dump
initial begin
  $dumpfile("sys_top.vcd");
  $dumpvars(0, tb_sys_top);   // testbench + DUT, all levels
end
always #10 REF_CLK = ~REF_CLK;
always #(UP/2.0) UART_CLK = ~UART_CLK;

reg scan_clk = 0, scan_rst = 1, test_mode = 0, SE_scan = 0;
reg [3:0] SI = 4'b0;
wire [3:0] SO;

// DUT: only the SYS_TOP ports are driven / observed (flattened gate-level netlist)
SYS_TOP dut (.UART_RX_IN(RX_IN), .REF_CLK(REF_CLK), .RST_N(RST), .UART_CLK(UART_CLK),
             .UART_TX_O(TX_OUT), .parity_error(PE), .framing_error(SE),
             .scan_clk(scan_clk), .scan_rst(scan_rst), .test_mode(test_mode),
             .SE(SE_scan), .SI(SI), .SO(SO));

integer cfg_pen = 1, cfg_ptyp = 0, tx_ratio = 32;
real rxbit, gapbits = 0;
initial rxbit = 32*UP;

integer seed = 32'h1badb002;
function integer rnd;
  input integer m;
  begin rnd = {$random(seed)} % m; end
endfunction

reg [7:0] mem [0:15];
task model_reset;
  integer i;
  begin
    for (i = 0; i < 16; i = i + 1) mem[i] = 0;
    mem[2] = 8'h81;
    mem[3] = 8'h20;
  end
endtask

reg [7:0] expq [0:8191];
integer ewr = 0, erd = 0, errors = 0, checks = 0;

// Port monitors: no X / Z on the outputs once reset has been released
integer xerr = 0;
always @(TX_OUT or PE or SE) if (RST === 1'b1 && $time > 100000)
  if ((^{TX_OUT, PE, SE}) === 1'bx) begin
    xerr = xerr + 1; errors = errors + 1;
    $display("[%0t] ERROR X/Z on outputs TX_OUT=%b PARITY_ERROR=%b FRAMING_ERROR=%b", $time, TX_OUT, PE, SE);
  end

task expb;
  input [7:0] b;
  begin expq[ewr % 8192] = b; ewr = ewr + 1; end
endtask

integer k;
reg [7:0] d;
reg pb, sb;
real tb_bit;
initial begin
  forever begin
    @(negedge TX_OUT);
    if (RST) begin
      tb_bit = tx_ratio * UP;
      #(tb_bit/2.0);
      if (TX_OUT === 1'b0) begin
        d = 0;
        for (k = 0; k < 8; k = k + 1) begin #(tb_bit); d[k] = TX_OUT; end
        if (cfg_pen) begin
          #(tb_bit); pb = TX_OUT;
          if (pb !== (cfg_ptyp ? ~(^d) : (^d))) begin
            errors = errors + 1; $display("[%0t] ERROR TX parity bit wrong for %h", $time, d);
          end
        end
        #(tb_bit); sb = TX_OUT;
        if (sb !== 1'b1) begin errors = errors + 1; $display("[%0t] ERROR TX stop bit not 1", $time); end
        if (erd >= ewr) begin
          errors = errors + 1; $display("[%0t] ERROR unexpected extra TX byte %h", $time, d);
        end else begin
          checks = checks + 1;
          if (d !== expq[erd % 8192]) begin
            errors = errors + 1;
            $display("[%0t] ERROR TX byte got %h expected %h (idx %0d)", $time, d, expq[erd % 8192], erd);
          end
          erd = erd + 1;
        end
      end
    end
  end
end

reg pe_ok = 0, se_ok = 0;
always @(posedge PE) if (!pe_ok && RST) begin errors = errors + 1; $display("[%0t] ERROR unexpected PARITY_ERROR", $time); end
always @(posedge SE) if (!se_ok && RST) begin errors = errors + 1; $display("[%0t] ERROR unexpected STOP_ERROR", $time); end

task send_frame;
  input [7:0] dd;
  input badpar;
  input badstop;
  integer i;
  reg p;
  begin
    @(negedge UART_CLK);   // launch RX data away from the UART_CLK sampling edge (GLS setup)
    RX_IN = 0; #(rxbit);
    for (i = 0; i < 8; i = i + 1) begin RX_IN = dd[i]; #(rxbit); end
    if (cfg_pen) begin
      p = cfg_ptyp ? ~(^dd) : (^dd);
      if (badpar) p = ~p;
      RX_IN = p; #(rxbit);
    end
    RX_IN = badstop ? 1'b0 : 1'b1; #(rxbit);
    RX_IN = 1;
    if (gapbits > 0) #(gapbits*rxbit);
  end
endtask

task tx;
  input [7:0] dd;
  begin send_frame(dd, 1'b0, 1'b0); end
endtask

task rf_write;
  input [3:0] a;
  input [7:0] dd;
  begin tx(8'hAA); tx({4'b0, a}); tx(dd); mem[a] = dd; end
endtask

task rf_read;
  input [3:0] a;
  begin expb(mem[a]); tx(8'hBB); tx({4'b0, a}); end
endtask

function [15:0] alu_model;
  input [7:0] A;
  input [7:0] B;
  input [3:0] f;
  reg [15:0] a16, b16;
  begin
    a16 = {8'b0, A}; b16 = {8'b0, B};
    case (f)
      4'd0:  alu_model = a16 + b16;
      4'd1:  alu_model = a16 - b16;
      4'd2:  alu_model = a16 * b16;
      4'd3:  alu_model = (b16 == 0) ? 16'h0 : a16 / b16;
      4'd4:  alu_model = a16 & b16;
      4'd5:  alu_model = a16 | b16;
      4'd6:  alu_model = ~(a16 & b16);
      4'd7:  alu_model = ~(a16 | b16);
      4'd8:  alu_model = a16 ^ b16;
      4'd9:  alu_model = ~(a16 ^ b16);
      4'd10: alu_model = (a16 == b16) ? 16'd1 : 16'd0;
      4'd11: alu_model = (a16 >  b16) ? 16'd2 : 16'd0;
      4'd12: alu_model = (a16 <  b16) ? 16'd3 : 16'd0;
      4'd13: alu_model = a16 >> 1;
      4'd14: alu_model = a16 << 1;
      default: alu_model = 16'h0;
    endcase
  end
endfunction

reg [15:0] r;
task alu_w;
  input [7:0] A;
  input [7:0] B;
  input [3:0] f;
  begin
    mem[0] = A; mem[1] = B;
    r = alu_model(A, B, f);
    expb(r[7:0]); expb(r[15:8]);
    tx(8'hCC); tx(A); tx(B); tx({4'b0, f});
  end
endtask

task alu_n;
  input [3:0] f;
  begin
    r = alu_model(mem[0], mem[1], f);
    expb(r[7:0]); expb(r[15:8]);
    tx(8'hDD); tx({4'b0, f});
  end
endtask

task wait_resp;
  input integer extra_bits;
  real lim, t;
  begin
    lim = (ewr - erd) * 14.0 * tx_ratio * UP + 300 * rxbit;
    t = 0;
    while (erd < ewr && t < lim) begin #(rxbit/2.0); t = t + rxbit/2.0; end
    if (erd < ewr) begin
      errors = errors + 1;
      $display("[%0t] ERROR timeout: %0d expected TX bytes never arrived", $time, ewr - erd);
      erd = ewr;
    end
    #(extra_bits * (tx_ratio * UP));
  end
endtask

task do_reset;
  begin
    #1000; RST = 0; #1000; RST = 1; #(40*UP + 1000);
    model_reset;
    cfg_pen = 1; cfg_ptyp = 0; tx_ratio = 32; gapbits = 0;
    erd = ewr; pe_ok = 0; se_ok = 0;
  end
endtask

task set_uart_cfg;
  input [5:0] pre;
  input typ;
  input en;
  begin
    rf_write(2, {pre, typ, en});
    cfg_pen = en; cfg_ptyp = typ;
    #(20*rxbit);
  end
endtask

task set_tx_ratio;
  input [7:0] rt;
  begin
    rf_write(3, rt);
    tx_ratio = rt;
    #(3*rxbit);
  end
endtask

task mini_suite;
  begin
    rf_write(5, 8'h3C); rf_read(5); wait_resp(0);
    rf_read(2); wait_resp(0);
    rf_read(3); wait_resp(0);
    alu_w(8'h37, 8'h12, 4'd0);  wait_resp(0);
    alu_w(8'hF0, 8'h0F, 4'd2);  wait_resp(0);
    alu_w(8'h0A, 8'h0A, 4'd10); wait_resp(0);
    alu_n(4'd1); wait_resp(0);
    alu_n(4'd13);
    wait_resp(15);
  end
endtask



integer e0, c0, a, f, i, n, cmd, pi, mi, ri;
reg [5:0] pre_v;
reg typ_v, en_v;
reg [7:0] rt_v;
reg [7:0] pa [0:5];
reg [7:0] pbv [0:5];

initial begin
  #2000000000;
  $display("WATCHDOG: simulation exceeded 2 s of simulated time");
  $finish;
end

initial begin
  pa[0] = 8'h0F; pbv[0] = 8'h03;
  pa[1] = 8'hFF; pbv[1] = 8'hFF;
  pa[2] = 8'h80; pbv[2] = 8'h7F;
  pa[3] = 8'h05; pbv[3] = 8'h0A;
  pa[4] = 8'h00; pbv[4] = 8'h01;
  pa[5] = 8'hA5; pbv[5] = 8'h5A;
  model_reset;
  #200 RST = 0; #500 RST = 1; #(40*UP + 1000);

  if ($test$plusargs("QUICK")) begin
    do_reset; e0 = errors; c0 = checks;
    mini_suite;
    $display("QUICK mini suite: %0s (%0d bytes, %0d errors)", (errors == 0) ? "PASS" : "FAIL", checks, errors);
    $finish;
  end

  e0 = errors; c0 = checks;
  for (a = 0; a < 16; a = a + 1) rf_read(a);
  wait_resp(15);
  $display("G1  reset defaults (read all 16 registers)             : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  e0 = errors; c0 = checks;
  for (a = 4; a < 16; a = a + 1) rf_write(a, (a * 16) ^ 8'hA7);
  for (a = 15; a >= 4; a = a - 1) rf_read(a);
  rf_write(0, 8'h5A); rf_write(1, 8'hC3); rf_read(0); rf_read(1);
  rf_write(7, 8'h00); rf_read(7); rf_write(7, 8'hFF); rf_read(7);
  rf_write(2, 8'h81); rf_write(3, 8'h20); rf_read(2); rf_read(3);
  wait_resp(15);
  $display("G2  register file write/read, addr 0..3 and 4..15      : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  do_reset; e0 = errors; c0 = checks;
  for (f = 0; f <= 14; f = f + 1) begin
    for (i = 0; i < 6; i = i + 1)
      if (!(f == 3 && pbv[i] == 0)) alu_w(pa[i], pbv[i], f);
    wait_resp(2);
  end
  $display("G3  ALU with operands (0xCC), fn 0..14 x 6 operand pairs : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  e0 = errors; c0 = checks;
  for (i = 0; i < 6; i = i + 1) begin
    alu_w(pa[i], pbv[i], 4'd0); wait_resp(0);
    for (f = 0; f <= 14; f = f + 1)
      if (!(f == 3 && pbv[i] == 0)) begin alu_n(f); wait_resp(0); end
  end
  wait_resp(15);
  $display("G4  ALU no operand (0xDD), fn 0..14 x 6 operand pairs   : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  e0 = errors; c0 = checks;
  rf_write(0, 8'h00); rf_write(1, 8'h00);
  alu_n(4'd0); wait_resp(0); alu_n(4'd1); wait_resp(0); alu_n(4'd2); wait_resp(0);
  alu_n(4'd4); wait_resp(0); alu_n(4'd6); wait_resp(0); alu_n(4'd7); wait_resp(0);
  alu_n(4'd9); wait_resp(0); alu_n(4'd10); wait_resp(0); alu_n(4'd11); wait_resp(0);
  alu_n(4'd12); wait_resp(0); alu_n(4'd13); wait_resp(0); alu_n(4'd14);
  wait_resp(15);
  rf_write(0, 8'hFF); rf_write(1, 8'h01);
  for (f = 0; f <= 14; f = f + 1) begin alu_n(f); wait_resp(0); end
  wait_resp(15);
  $display("G4b ALU corner operands (0/0, FF/01)                    : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  do_reset; e0 = errors; c0 = checks;
  for (n = 0; n < 80; n = n + 1) begin
    gapbits = rnd(3);
    cmd = rnd(10);
    if (cmd < 4)      rf_write(4 + rnd(12), rnd(256));
    else if (cmd < 6) rf_read(4 + rnd(12));
    else if (cmd < 8) begin
      a = rnd(256); f = rnd(15); i = rnd(256);
      if (f == 3 && i == 0) i = 1;
      alu_w(a, i, f);
    end else begin
      f = rnd(15);
      if (f == 3 && mem[1] == 0) f = 0;
      alu_n(f);
    end
  end
  wait_resp(15); gapbits = 0;
  $display("G5  80 random back-to-back commands, random gaps       : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  do_reset; e0 = errors; c0 = checks;
  for (pi = 0; pi < 4; pi = pi + 1) begin
    for (mi = 0; mi < 4; mi = mi + 1) begin
      case (pi) 0: pre_v = 32; 1: pre_v = 16; 2: pre_v = 8; default: pre_v = 4; endcase
      case (mi) 0: begin typ_v = 0; en_v = 0; end
                1: begin typ_v = 0; en_v = 1; end
                2: begin typ_v = 1; en_v = 1; end
                default: begin typ_v = 1; en_v = 0; end endcase
      set_uart_cfg(pre_v, typ_v, en_v);
      mini_suite;
    end
  end
  set_uart_cfg(32, 0, 1);
  mini_suite;
  $display("G6  prescale 32/16/8/4 x (par off, even, odd, type-only): %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  do_reset; e0 = errors; c0 = checks;
  for (ri = 0; ri < 11; ri = ri + 1) begin
    case (ri) 0: rt_v = 16; 1: rt_v = 64; 2: rt_v = 33; 3: rt_v = 8; 4: rt_v = 4;
              5: rt_v = 3;  6: rt_v = 2;  7: rt_v = 1;  8: rt_v = 100; 9: rt_v = 255;
              default: rt_v = 32; endcase
    set_tx_ratio(rt_v);
    mini_suite;
  end
  $display("G7  TX division ratio 16/64/33/8/4/3/2/1/100/255/32     : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  do_reset; e0 = errors; c0 = checks;
  set_tx_ratio(200);
  alu_w(8'h21, 8'h43, 4'd0);
  for (i = 0; i < 4; i = i + 1) alu_n(i);
  wait_resp(15);
  $display("G8  slow TX (ratio 200), 5 ALU commands, FIFO fills    : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  do_reset; e0 = errors; c0 = checks;
  pe_ok = 1; send_frame(8'hBB, 1'b1, 1'b0); #(2*rxbit);
  if (PE !== 1'b1) begin errors = errors + 1; $display("ERROR PARITY_ERROR not asserted on bad parity frame"); end
  rf_write(6, 8'h3C); rf_read(6); wait_resp(15); pe_ok = 0;
  se_ok = 1; send_frame(8'hBB, 1'b0, 1'b1); #(3*rxbit);
  if (SE !== 1'b1) begin errors = errors + 1; $display("ERROR STOP_ERROR not asserted on bad stop frame"); end
  rf_write(7, 8'hC5); rf_read(7); wait_resp(15); se_ok = 0;
  @(negedge UART_CLK); RX_IN = 0; #(0.25*rxbit); RX_IN = 1; #(3*rxbit);
  rf_write(8, 8'h99); rf_read(8); wait_resp(15);
  pe_ok = 1; tx(8'hAA); tx(8'h09); send_frame(8'h77, 1'b1, 1'b0);
  tx(8'h66); mem[9] = 8'h66;
  rf_read(9); wait_resp(15); pe_ok = 0;
  $display("G9  parity err / stop err / start glitch / bad data    : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  e0 = errors; c0 = checks;
  tx(8'hCC); tx(8'h11);
  fork
    begin tx(8'h22); end
    begin #(5*rxbit); RST = 0; #(300); RST = 1; end
  join
  RX_IN = 1; #(3*rxbit);
  do_reset;
  rf_read(2); rf_read(3); rf_write(5, 8'h6E); rf_read(5); alu_w(8'h09, 8'h03, 4'd2);
  wait_resp(15);
  if (TX_OUT !== 1'b1) begin errors = errors + 1; $display("ERROR TX_OUT not idle high"); end
  $display("G10 reset in the middle of a command, then recovery     : %0s (%0d bytes)", (errors == e0) ? "PASS" : "FAIL", checks - c0);

  $display("----------------------------------------------------------------");
  $display("TOTAL: %0d UART response bytes checked, %0d errors", checks, errors);
  if (errors == 0) $display("RESULT: ALL TESTS PASSED");
  else             $display("RESULT: TESTS FAILED");
  $finish;
end

endmodule /* //smaller version for prime time vcd
`timescale 1ns/1ps

// Small testbench for power analysis: reset, 1 register write/read, 3 ALU ops.
// Uses default UART config (parity enabled/even, prescale 32, TX ratio 32).
module tb_sys_top;

real UP = 271.2673611;                 // UART_CLK period (ns)
reg REF_CLK = 0, UART_CLK = 0, RST = 0, RX_IN = 1;
wire TX_OUT, PE, SE;
wire [3:0] SO;

always #10 REF_CLK = ~REF_CLK;
always #(UP/2.0) UART_CLK = ~UART_CLK;

SYS_TOP dut (.UART_RX_IN(RX_IN), .REF_CLK(REF_CLK), .RST_N(RST), .UART_CLK(UART_CLK),
             .UART_TX_O(TX_OUT), .parity_error(PE), .framing_error(SE),
             .scan_clk(1'b0), .scan_rst(1'b1), .test_mode(1'b0),
             .SE(1'b0), .SI(4'b0), .SO(SO));

// ---------------- VCD (use in PT: read_vcd ... -strip_path tb_sys_top/dut) ----------------
initial begin
  $dumpfile("sys_top.vcd");
  $dumpvars(0, dut);
end

// ---------------- RX frame driver ----------------
real rxbit;
initial rxbit = 32*UP;

task send_frame;
  input [7:0] dd;
  integer i;
  begin
    @(negedge UART_CLK);               // launch away from the sampling edge (GLS setup)
    RX_IN = 0; #(rxbit);
    for (i = 0; i < 8; i = i + 1) begin RX_IN = dd[i]; #(rxbit); end
    RX_IN = ^dd; #(rxbit);             // even parity
    RX_IN = 1;   #(rxbit);             // stop
  end
endtask

// ---------------- TX monitor + scoreboard ----------------
reg [7:0] expq [0:63];
integer ewr = 0, erd = 0, errors = 0;
reg [7:0] d;
integer k;

always @(negedge TX_OUT) if (RST) begin
  #(32*UP/2.0);
  if (TX_OUT === 1'b0) begin
    d = 0;
    for (k = 0; k < 8; k = k + 1) begin #(32*UP); d[k] = TX_OUT; end
    #(32*UP);                          // parity bit
    #(32*UP);                          // stop bit
    if (erd < ewr && d === expq[erd]) $display("[%0t] TX byte %h OK", $time, d);
    else begin errors = errors + 1; $display("[%0t] ERROR TX byte %h", $time, d); end
    erd = erd + 1;
  end
end

// ---------------- Commands ----------------
task expb; input [7:0] b; begin expq[ewr] = b; ewr = ewr + 1; end endtask

task wait_resp;
  integer t;
  begin
    t = 0;
    while (erd < ewr && t < 4000) begin #(rxbit/2.0); t = t + 1; end
    if (erd < ewr) begin errors = errors + 1; $display("ERROR timeout"); erd = ewr; end
    #(15*rxbit);
  end
endtask

reg [15:0] r;

initial begin
  #200 RST = 0; #500 RST = 1; #(40*UP + 1000);

  // write reg 5 = 3C, read it back
  send_frame(8'hAA); send_frame(8'h05); send_frame(8'h3C);
  expb(8'h3C);
  send_frame(8'hBB); send_frame(8'h05);
  wait_resp;

  // ALU with operands: 0x37 + 0x12 (fn 0)
  r = 16'h37 + 16'h12; expb(r[7:0]); expb(r[15:8]);
  send_frame(8'hCC); send_frame(8'h37); send_frame(8'h12); send_frame(8'h00);
  wait_resp;

  // ALU with operands: 0xF0 * 0x0F (fn 2)
  r = 16'hF0 * 16'h0F; expb(r[7:0]); expb(r[15:8]);
  send_frame(8'hCC); send_frame(8'hF0); send_frame(8'h0F); send_frame(8'h02);
  wait_resp;

  // ALU no operands (uses regs 0/1): fn 1 (A-B) on 0xF0, 0x0F
  r = 16'hF0 - 16'h0F; expb(r[7:0]); expb(r[15:8]);
  send_frame(8'hDD); send_frame(8'h01);
  wait_resp;

  $display("%0d bytes checked, %0d errors -> %0s", erd, errors, (errors == 0) ? "PASS" : "FAIL");
  $finish;
end

initial begin
  #50000000;                           // 50 ms watchdog
  $display("WATCHDOG timeout");
  $finish;
end

endmodule*/
