`timescale 1ns/1ps

`ifndef NO_ICG_MODEL
module TLATNCAX12M(input E, input CK, output ECK);
reg q;
always @(CK or E) if (!CK) q = E;
assign ECK = CK & q;
endmodule
`endif

module tb_sys_top;

real UP = 271.2673611;
reg REF_CLK = 0, UART_CLK = 0, RST = 0, RX_IN = 1;
wire TX_OUT, PE, SE;

always #10 REF_CLK = ~REF_CLK;
always #(UP/2.0) UART_CLK = ~UART_CLK;

SYS_TOP dut (.RX_IN(RX_IN), .REF_CLK(REF_CLK), .RST(RST), .UART_CLK(UART_CLK),
             .TX_OUT(TX_OUT), .PARITY_ERROR(PE), .STOP_ERROR(SE));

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

reg f_wclk = 0, f_rclk = 0, f_wrst = 1, f_rrst = 1, f_winc = 0, f_rinc = 0, f_en = 0;
reg [7:0] f_wdata = 0;
wire [7:0] f_rdata;
wire f_empty, f_full;
ASYNC_FIFO #(.DATA_WIDTH(8)) fifo_dut (
  .w_data(f_wdata), .w_inc(f_winc), .w_clk(f_wclk), .w_rst_n(f_wrst),
  .r_clk(f_rclk), .r_rst_n(f_rrst), .r_inc(f_rinc),
  .r_data(f_rdata), .r_empty(f_empty), .w_full(f_full));

real f_rhalf = 4340.0;
integer f_wprob = 50, f_rprob = 50;
reg [7:0] f_q [0:1023];
integer f_wp = 0, f_rp = 0, f_err = 0, f_maxocc = 0, f_fullseen = 0, f_emptyseen = 0;

always #10 if (f_en) f_wclk = ~f_wclk;
always begin #(f_rhalf) if (f_en) f_rclk = ~f_rclk; end

always @(posedge f_wclk) if (f_wrst && f_winc && !f_full) begin f_q[f_wp % 1024] = f_wdata; f_wp = f_wp + 1; end
always @(posedge f_rclk) if (f_rrst && f_rinc && !f_empty) begin
  if (f_rp >= f_wp) begin f_err = f_err + 1; $display("ERROR FIFO read of unwritten data"); end
  else if (f_rdata !== f_q[f_rp % 1024]) begin
    f_err = f_err + 1; $display("ERROR FIFO data mismatch rp=%0d got %h exp %h", f_rp, f_rdata, f_q[f_rp % 1024]);
  end
  f_rp = f_rp + 1;
end
always @(posedge f_wclk) begin
  if (f_wp - f_rp > f_maxocc) f_maxocc = f_wp - f_rp;
  if (f_wp - f_rp > 8) begin f_err = f_err + 1; $display("ERROR FIFO overflow occupancy %0d", f_wp - f_rp); end
  if (f_full) f_fullseen = f_fullseen + 1;
end
always @(posedge f_rclk) if (f_empty) f_emptyseen = f_emptyseen + 1;
always @(posedge f_wclk) begin
  #1; f_winc = f_wrst && (rnd(100) < f_wprob); f_wdata = rnd(256);
end
always @(posedge f_rclk) begin
  #1; f_rinc = f_rrst && (rnd(100) < f_rprob);
end

task f_phase;
  input integer wpr;
  input integer rpr;
  input real rh;
  input integer ncyc;
  begin
    f_wprob = wpr; f_rprob = rpr; f_rhalf = rh;
    repeat (ncyc) @(posedge f_wclk);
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
  $stop;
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
  RX_IN = 0; #(0.25*rxbit); RX_IN = 1; #(3*rxbit);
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

  e0 = errors; c0 = f_rp;
  f_en = 1;
  #5 f_wrst = 0; f_rrst = 0; #100 f_wrst = 1; f_rrst = 1; #50;
  if (f_empty !== 1'b1 || f_full !== 1'b0) begin
    f_err = f_err + 1; $display("ERROR FIFO flags after reset empty=%b full=%b", f_empty, f_full);
  end
  f_phase(90, 10, 4340.0, 4000);
  f_phase(10, 90, 4340.0, 4000);
  f_phase(70, 70, 5.0,    8000);
  f_phase(70, 70, 13.0,   8000);
  f_phase(100, 100, 10.0, 8000);
  f_phase(100, 100, 25.0, 8000);
  f_phase(60, 60, 7.3,    8000);
  f_phase(0, 100, 10.0,   200);
  f_wprob = 0; f_rprob = 100; f_rhalf = 10.0;
  repeat (100) @(posedge f_rclk);
  if (f_wp !== f_rp) begin f_err = f_err + 1; $display("ERROR FIFO not drained wp=%0d rp=%0d", f_wp, f_rp); end
  if (f_empty !== 1'b1) begin f_err = f_err + 1; $display("ERROR FIFO empty flag not set after drain"); end
  errors = errors + f_err;
  f_en = 0;
  $display("G11 standalone async FIFO stress (7 clock scenarios)    : %0s (%0d words, max occupancy %0d)", (f_err == 0) ? "PASS" : "FAIL", f_rp, f_maxocc);

  $display("----------------------------------------------------------------");
  $display("TOTAL: %0d UART response bytes checked, %0d FIFO words, %0d errors", checks, f_rp, errors);
  if (errors == 0) $display("RESULT: ALL TESTS PASSED");
  else             $display("RESULT: TESTS FAILED");
  $stop;
end

endmodule
