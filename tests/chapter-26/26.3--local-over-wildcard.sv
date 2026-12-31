// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/995
// Based on https://github.com/aionhw/xezim/issues/1530


/*
:name: local_name_over_wildcard_import
:description: declarations of a module take precedence over wildcard imports
:tags: 26.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package p;
  localparam int W = 8;
  localparam int N = 7;
endpackage

module sub #(parameter int W = 3);
  import p::*;
  logic [W-1:0] v;
  int n;
  assign n = N;
endmodule

module top;
  int N = 1;

  sub a();
  sub #(.W(5)) b();

  initial begin
    #1;
    $display(":assert: ((%0d == 3) and (%0d == 3) and (%0d == 7))", a.W, $bits(a.v), a.n);
    $display(":assert: ((%0d == 5) and (%0d == 5) and (%0d == 7))", b.W, $bits(b.v), b.n);
    $display(":assert: ((%0d == 8) and (%0d == 1))", p::W, N);
  end
endmodule
