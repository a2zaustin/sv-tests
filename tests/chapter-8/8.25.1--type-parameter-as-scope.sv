// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1737
// Based on https://github.com/aionhw/xezim/issues/2886
// Based on https://github.com/aionhw/xezim-core/issues/276


/*
:name: class_type_parameter_as_scope
:description: a type parameter bound to a class is the prefix of a class scope
:tags: 8.25.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  class impl #(int W = 4);
    typedef logic [W-1:0] word_t;

    static function int size();
      return W;
    endfunction
  endclass

  class user #(type T = impl #(3));
    typedef T::word_t word_t;

    static function int size();
      return T::size() + 100;
    endfunction
  endclass

  user #(impl #(70))::word_t v;

  initial begin
    v = '1;
    $display(":assert: (%0d == 70)", $countones(v));
    $display(":assert: (%0d == 170)", user #(impl #(70))::size());
    $display(":assert: (%0d == 103)", user #()::size());
  end
endmodule
