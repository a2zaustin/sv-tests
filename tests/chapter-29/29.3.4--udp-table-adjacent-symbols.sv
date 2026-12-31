// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/41


/*
:name: udp_table_adjacent_symbols
:description: the symbols of a state table field need no white space between them
:tags: 29.3.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
primitive mux (o, s, a, b);
  output o;
  input s, a, b;
  table
    00?:0;
    01?:1;
    1?0:0;
    1?1:1;
    x00:0;
    x11:1;
  endtable
endprimitive

primitive dff (output reg q, input clk, d, rst);
  table
    (01)00:?:0;
    (01)10:?:1;
    ??1:?:0;
    (?0)?0:?:-;
    ?*0:?:-;
    ??(?0):?:-;
  endtable
endprimitive

module top;
  logic s, a, b;
  logic clk, d, rst;
  wire o, q;
  string r;

  mux u1 (o, s, a, b);
  dff u2 (q, clk, d, rst);

  initial begin
    for (int i = 0; i < 8; i++) begin
      {s, a, b} = i[2:0];
      #1 r = {r, $sformatf("%b", o)};
    end
    $display(":assert: ('%s' == '00110101')", r);
    s = 1'bx; a = 0; b = 0;
    #1 $display(":assert: ('%b' == '0')", o);
    a = 1; b = 1;
    #1 $display(":assert: ('%b' == '1')", o);
    b = 0;
    #1 $display(":assert: ('%b' == 'x')", o);

    rst = 1;
    #1 clk = 0;
    #1 d = 1;
    #1 $display(":assert: ('%b' == '0')", q);
    rst = 0;
    #1 clk = 1;
    #1 $display(":assert: ('%b' == '1')", q);
    d = 0;
    #1 clk = 0;
    #1 $display(":assert: ('%b' == '1')", q);
    rst = 1;
    #1 $display(":assert: ('%b' == '0')", q);
  end
endmodule
