// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/693


/*
:name: class_instance_constant_second_assignment
:description: two assignments of an instance constant in the constructor
:should_fail_because: an instance constant can be assigned only once in the constructor
:tags: 8.19
:unsynthesizable: 1
*/
module top;
  class c;
    const int size;

    function new();
      size = 20;
      size = 21;
    endfunction
  endclass

  c h;

  initial h = new;
endmodule
