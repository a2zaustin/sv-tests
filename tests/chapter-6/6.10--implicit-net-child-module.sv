// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/982


/*
:name: implicit_net_child_module
:description: implicit nets from a primitive terminal, a port connection and an assignment target in a child module
:tags: 6.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf (input logic i, output wire o);
  assign o = i;
endmodule

module child (input logic a, output wire [2:0] q);
  buf g (gate_net, a);
  leaf m (.i(a), .o(port_net));
  assign assign_net = a;
  assign q = {gate_net, port_net, assign_net};
endmodule

module top;
  logic a = 0;
  wire [2:0] q;
  child u (.a(a), .q(q));

  initial begin
    #1;
    $display(":assert: ('%b' == '000')", q);
    a = 1;
    #1;
    $display(":assert: ('%b' == '111')", q);
  end
endmodule
