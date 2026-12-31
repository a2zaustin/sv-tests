// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2683
// Based on https://github.com/aionhw/xezim/issues/3201
// Based on https://github.com/aionhw/xezim/issues/2306


/*
:name: xz_to_2state
:description: x and z bits become zero when they are stored in a 2-state type
:tags: 6.11.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
package pkg;
  bit [3:0] v;
endpackage

module top;
  typedef struct packed { bit [3:0] two; logic [3:0] four; } mixed_t;

  logic [3:0] d = 4'b1x0z;
  bit [3:0] a;
  bit [7:0] b = '1;
  mixed_t s;
  int delayed;
  int count;

  assign #1 delayed = d;

  initial begin
    a = d;
    b[5:2] = d;
    s.two = d;
    s.four = d;
    pkg::v = d;
    for (int i = d; i < 10; i++)
      count++;
    #2;
    $display(":assert: ('%b' == '1000')", a);
    $display(":assert: ('%b' == '11100011')", b);
    $display(":assert: ('%b' == '10001x0z')", s);
    $display(":assert: ('%b' == '1000')", pkg::v);
    $display(":assert: (%0d == 2)", count);
    $display(":assert: (%0d == 8)", delayed);
  end
endmodule
