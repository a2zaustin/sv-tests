// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1712


/*
:name: class_nested_class_nonstatic_access
:description: a nested class has no implicit access to non-static members of its outer class
:should_fail_because: a non-static property of the outer class is used without an object
:tags: 8.23
:unsynthesizable: 1
*/
module top;
  class outer;
    int x;

    class inner;
      function int get();
        return x;
      endfunction
    endclass
  endclass

  outer::inner i;

  initial i = new;
endmodule
