// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/173


/*
:name: gate_and_net_delay
:description: the delay of a net adds to the delay of the gate that drives it
:tags: 28.16
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic a;
  wire #(2, 3) w;

  buf #(1, 5) g (w, a);

  initial begin
    a = 1;
    // gate falls after 5, the net 3 later
    #40 a = 0;
    #7 $display(":assert: ('%b' == '1')", w);
    #2 $display(":assert: ('%b' == '0')", w);
    // gate rises after 1, the net 2 later
    #31 a = 1;
    #2 $display(":assert: ('%b' == '0')", w);
    #2 $display(":assert: ('%b' == '1')", w);
  end
endmodule
