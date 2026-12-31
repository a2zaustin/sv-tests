// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2148


/*
:name: dpi_same_c_name_signature_invalid
:description: two imports of one C name with different type signatures
:tags: 35.4
:should_fail_because: all declarations of a C identifier must have the same type signature
:unsynthesizable: 1
*/
module top;
  import "DPI-C" c_call = function int call_a(input int i);
  import "DPI-C" c_call = function int call_b(input real r);

  int a, b;

  initial begin
    a = call_a(1);
    b = call_b(2.0);
  end
endmodule
