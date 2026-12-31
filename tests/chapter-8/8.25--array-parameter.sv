// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/423


/*
:name: class_array_parameter
:description: an unpacked array as a class value parameter and as a class localparam
:tags: 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class tab #(int N = 4, int T [4] = '{1, 2, 3, 4});
    localparam int L [4] = '{N, N + 1, N + 2, N + 3};

    static function int t(int i);
      return T[i];
    endfunction

    static function int l(int i);
      return L[i];
    endfunction
  endclass

  typedef tab #(5, '{9, 8, 7, 6}) tab5;

  initial begin
    $display(":assert: (%0d == 6)", tab5::t(3));
    $display(":assert: (%0d == 8)", tab5::l(3));
    $display(":assert: (%0d == 5)", tab5::L[0]);
    $display(":assert: (%0d == 4)", tab #()::t(3));
    $display(":assert: (%0d == 7)", tab #()::L[3]);
  end
endmodule
