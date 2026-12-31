// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2773
// Based on https://github.com/aionhw/xezim/issues/1193


/*
:name: part_select_partial_out_of_range_write
:description: write to a part-select partly or wholly outside the vector
:tags: 11.5.1
:type: simulation elaboration parsing
*/
module top;
  typedef struct packed { logic [11:0] m; logic [3:0] t; } rec_t;
  logic [11:0] v;
  rec_t s;
  int k;

  initial begin
    v = 0;
    s = 0;
    k = 6;
    v[k +: 8] = 8'hfa;
    s.m[k +: 8] = 8'hfa;
    $display(":assert: ('%h %h' == 'e80 e800')", v, s);
    v = 0;
    s = 0;
    k = -2;
    v[k +: 8] = 8'hfa;
    s.m[k +: 8] = 8'hfa;
    $display(":assert: ('%h %h' == '03e 03e0')", v, s);
    v = 12'hfff;
    s = 16'hffff;
    k = -9;
    v[k +: 8] = 8'h00;
    s.m[k +: 8] = 8'h00;
    $display(":assert: ('%h %h' == 'fff ffff')", v, s);
  end
endmodule
