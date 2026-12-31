// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/759
// Based on https://github.com/aionhw/xezim-core/issues/564
// Based on https://github.com/aionhw/xezim-core/issues/274


/*
:name: type_parameter_packed_array
:description: packed dimensions on a type parameter and on its actual type
:tags: 6.20.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module child #(
    parameter type T = logic,
    localparam type PAIR_T = T [1:0]
) (input T i, output int t_bits, output int pair_bits, output int local_bits, output logic same);
  assign t_bits = $bits(T);
  assign pair_bits = $bits(PAIR_T);
  always_comb begin
    T [1:0] tmp;
    tmp = '0;
    tmp[1] = i;
    local_bits = $bits(tmp);
    same = (tmp[1] == i) && (tmp[0] == '0);
  end
endmodule

module top;
  typedef logic [11:0] elem_t;
  int t_bits, pair_bits, local_bits;
  logic same;

  child #(.T(elem_t [2:0])) u (
      .i(36'h123456789), .t_bits(t_bits), .pair_bits(pair_bits),
      .local_bits(local_bits), .same(same));

  initial begin
    #1;
    $display(":assert: (%0d == 36)", t_bits);
    $display(":assert: (%0d == 72)", pair_bits);
    $display(":assert: (%0d == 72)", local_bits);
    $display(":assert: ('%b' == '1')", same);
  end
endmodule
