// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/741
// Based on https://github.com/aionhw/xezim/issues/2142
// Based on https://github.com/aionhw/xezim/issues/3096


/*
:name: class_specialization_identity
:description: specializations with equal parameters share static properties and others do not
:tags: 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class cfg;
    localparam int N = 4;
  endclass

  class db #(type T = int, int N = 5);
    static int count;
  endclass

  typedef int my_int;

  initial begin
    db #()::count = 1;
    db #(int, 6)::count = 2;
    db #(byte)::count = 3;
    // these all name db #(int, 5)
    db #(int, cfg::N + 1)::count += 10;
    db #(.N(5))::count += 100;
    db #(my_int, 5)::count += 1000;
    $display(":assert: (%0d == 1111)", db #(int, 5)::count);
    $display(":assert: (%0d == 2)", db #(.N(6), .T(int))::count);
    $display(":assert: (%0d == 3)", db #(byte, 5)::count);
  end
endmodule
