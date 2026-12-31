// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/662


/*
:name: module_header_import
:description: package import in a module header used by parameters and ports
:tags: 26.4
:type: simulation elaboration parsing
*/
package p;
  parameter int unsigned N = 2;
  typedef logic [7:0] word_t;
endpackage

module sub import p::*; #(parameter word_t R [N] = '{8'h1, 8'h2})(
  input word_t d,
  output word_t q
);
  assign q = R[N-1] + d;
endmodule

module top;
  logic [7:0] q1, q2;

  sub a(.d(8'h10), .q(q1));
  sub #(.R('{8'h5, 8'h6})) b(.d(8'h20), .q(q2));

  initial begin
    #1;
    $display(":assert: (('%h' == '12') and ('%h' == '26'))", q1, q2);
  end
endmodule
