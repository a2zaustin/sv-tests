// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3033


/*
:name: cont_assign_delays_per_member
:description: different delays on drivers of separate members of a structure net
:tags: 10.3.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } pair_t;
  logic x = 1'b0;
  wire pair_t p;
  assign #(1, 4) p.a = {4{x}};
  assign #1 p.b = {4{x}};

  initial begin
    #10 x = 1'b1;
    #2 $display(":assert: ('%h' == 'ff')", p);
    #8 x = 1'b0;
    // b falls after 1, a after 4
    #2 $display(":assert: ('%h' == 'f0')", p);
    #3 $display(":assert: ('%h' == '00')", p);
  end
endmodule
