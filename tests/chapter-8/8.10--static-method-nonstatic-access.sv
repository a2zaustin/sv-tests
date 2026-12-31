// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1711


/*
:name: class_static_method_nonstatic_access
:description: a static method has no access to non-static properties
:should_fail_because: a static method accesses a non-static property
:tags: 8.10
:unsynthesizable: 1
*/
module top;
  class c;
    int x;

    static function int get();
      return x;
    endfunction
  endclass

  int r;

  initial r = c::get();
endmodule
