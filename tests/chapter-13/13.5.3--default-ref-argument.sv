// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_func_ref_arg_default.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: default_ref_argument
:description: a ref argument with a default refers to the default variable itself
:tags: 13.5.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int shared = 5;
  int other = 1;

  function automatic void add10(ref int r = shared);
    r = r + 10;
  endfunction

  initial begin
    add10();
    add10(other);
    add10();
    $display(":assert: (%0d == 25)", shared);
    $display(":assert: (%0d == 11)", other);
  end
endmodule
