// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1713


/*
:name: class_incompatible_specializations
:description: assignment between objects of different specializations of a class
:should_fail_because: different specializations of a parameterized class are different types
:tags: 8.25
:unsynthesizable: 1
*/
module top;
  class c #(int P = 1);
    int x;
  endclass

  c #(1) a;
  c #(2) b;

  initial begin
    b = new;
    a = b;
  end
endmodule
