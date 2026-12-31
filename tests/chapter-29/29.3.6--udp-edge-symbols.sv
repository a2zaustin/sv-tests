// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/612


/*
:name: udp_edge_symbols
:description: which value changes the udp edge symbols r, f, p, n and (bx) match
:tags: 29.3.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
// Each output toggles on the edge under test and holds on the others.
primitive toggle_p (output reg q, input c);
  initial q = 1'b0;
  table
    p : 0 : 1;
    p : 1 : 0;
    n : ? : -;
  endtable
endprimitive

primitive toggle_r (output reg q, input c);
  initial q = 1'b0;
  table
    r    : 0 : 1;
    r    : 1 : 0;
    f    : ? : -;
    (?x) : ? : -;
    (x?) : ? : -;
  endtable
endprimitive

primitive toggle_bx (output reg q, input c);
  initial q = 1'b0;
  table
    (bx) : 0 : 1;
    (Bx) : 1 : 0;
    (x?) : ? : -;
    (bb) : ? : -;
  endtable
endprimitive

module top;
  logic c;
  wire qp, qr, qbx;
  string sp, sr, sbx;
  logic seq[8] = '{1'b0, 1'b1, 1'bx, 1'b1, 1'b0, 1'bx, 1'b0, 1'b1};

  toggle_p u1 (qp, c);
  toggle_r u2 (qr, c);
  toggle_bx u3 (qbx, c);

  initial begin
    #1;
    foreach (seq[i]) begin
      c = seq[i];
      #1;
      sp  = {sp,  $sformatf("%b", qp)};
      sr  = {sr,  $sformatf("%b", qr)};
      sbx = {sbx, $sformatf("%b", qbx)};
    end
    $display(":assert: ('%s' == '01100110')", sp);
    $display(":assert: ('%s' == '01111110')", sr);
    $display(":assert: ('%s' == '00111000')", sbx);
  end
endmodule
