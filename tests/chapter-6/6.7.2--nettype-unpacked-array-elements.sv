// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/718
// Based on https://github.com/aionhw/xezim/issues/946


/*
:name: nettype_unpacked_array_elements
:description: a net of an unpacked array nettype takes the whole value of its driver in a child module
:tags: 6.7.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
typedef real triple_t [3];
nettype triple_t triple_net;

module source (input real v, output triple_net p);
  assign p = '{v, 0.0, 2.5};
endmodule

module top;
  real v = 1.5;
  triple_net w;

  source u (.v(v), .p(w));

  initial begin
    #1;
    $display(":assert: (%f == 1.5)", w[0]);
    $display(":assert: (%f == 0.0)", w[1]);
    $display(":assert: (%f == 2.5)", w[2]);
    v = -3.5;
    #1;
    $display(":assert: (%f == -3.5)", w[0]);
  end
endmodule
