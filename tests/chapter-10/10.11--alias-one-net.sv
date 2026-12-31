// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1092
// Based on https://github.com/aionhw/xezim/issues/1871


/*
:name: net_alias_one_net
:description: aliased names act as one net across statements, scopes and drivers
:tags: 10.11
:type: simulation elaboration parsing
*/
module joiner(inout wire p, inout wire q);
  alias p = q;
endmodule

module top;
  // drivers on both names are resolved together
  wor a, b;
  alias a = b;
  assign a = 1'b0;
  assign b = 1'b1;

  // the effects of several alias statements are cumulative
  wire c, d, e;
  alias c = d;
  alias e = d;
  assign c = 1'b1;

  // alias in a generate block
  wire g1, g2;
  if (1) begin : g
    alias g1 = g2;
  end
  assign g1 = 1'b1;

  // alias of the ports of an instance
  wire j1, j2;
  joiner u(j1, j2);
  assign j2 = 1'b1;

  // swapped halves
  wire [7:0] m, n;
  alias {m[3:0], m[7:4]} = n;
  assign m = 8'h3c;

  initial begin
    #1;
    $display(":assert: ('%b%b' == '11')", a, b);
    $display(":assert: ('%b%b%b' == '111')", c, d, e);
    $display(":assert: ('%b' == '1')", g2);
    $display(":assert: ('%b' == '1')", j1);
    $display(":assert: ('%h' == 'c3')", n);
  end
endmodule
