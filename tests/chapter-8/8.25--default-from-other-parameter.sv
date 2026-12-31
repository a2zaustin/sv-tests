// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/745
// Based on https://github.com/aionhw/xezim/issues/747


/*
:name: class_default_from_other_parameter
:description: a parameter default that names earlier parameters uses their overridden values
:tags: 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class pair #(type A = byte, type B = A, int N = $bits(B));
    static function int size_b();
      return $bits(B);
    endfunction

    static function int n();
      return N;
    endfunction
  endclass

  class sub #(type X = int) extends pair #(.A(X));
  endclass

  initial begin
    $display(":assert: (%0d == 8)", pair #()::size_b());
    $display(":assert: (%0d == 16)", pair #(shortint)::size_b());
    $display(":assert: (%0d == 16)", pair #(shortint)::n());
    $display(":assert: (%0d == 64)", pair #(.B(longint))::n());
    $display(":assert: (%0d == 64)", sub #(longint)::size_b());
    $display(":assert: (%0d == 3)", pair #(.N(3))::n());
  end
endmodule
