// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/336
// Based on https://github.com/aionhw/xezim-core/issues/352


/*
:name: constant_function_array_result
:description: a constant function can return a multidimensional unpacked array
:tags: 13.4.3
:type: simulation elaboration parsing
*/
module top;
  typedef int matrix_t [1:0][1:0];

  function automatic matrix_t make();
    matrix_t m;
    for (int i = 0; i < 2; i++)
      for (int j = 0; j < 2; j++)
        m[i][j] = i * 10 + j + 1;
    return m;
  endfunction

  localparam matrix_t M = make();
  logic [M[1][0]-1:0] v;

  initial begin
    $display(":assert: (%0d == 1)", M[0][0]);
    $display(":assert: (%0d == 2)", M[0][1]);
    $display(":assert: (%0d == 12)", M[1][1]);
    $display(":assert: (%0d == 11)", $bits(v));
  end
endmodule
