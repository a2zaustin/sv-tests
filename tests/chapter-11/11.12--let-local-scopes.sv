// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/283
// Based on https://github.com/aionhw/xezim/issues/2029


/*
:name: let_local_scopes
:description: let declared in a function and a block, and referenced through a package
:tags: 11.12
:type: simulation elaboration parsing
*/
package pkg;
  localparam int K = 7;
  let LIM = K + 1;
  let add(a, b = 3) = a + b + K;
endpackage

module top;
  function automatic int largest(int x, int y);
    let max(a, b) = (a > b) ? a : b;
    return max(x, y);
  endfunction

  initial begin
    let square(v) = v * v;
    $display(":assert: (%0d == 9)", largest(4, 9));
    $display(":assert: (%0d == 36)", square(2 + 4));
    $display(":assert: (%0d == 8)", pkg::LIM);
    $display(":assert: (%0d == 12)", pkg::add(2));
  end
endmodule
