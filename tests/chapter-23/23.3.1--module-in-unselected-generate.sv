// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2122


/*
:name: module_in_unselected_generate
:description: a module instantiated only in an unselected generate block is not a top-level module
:tags: 23.3.1
*/
module unused;
  $error("module was elaborated");
endmodule

module top;
  if (0) begin : g
    unused u();
  end
endmodule
