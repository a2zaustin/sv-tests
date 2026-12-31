// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/779


/*
:name: class_local_typedef_from_outside
:description: a local type declaration is not visible outside its class
:should_fail_because: a local typedef is used outside its class
:tags: 8.18
:unsynthesizable: 1
*/
module top;
  class c;
    local typedef int hidden_t;
    hidden_t x;
  endclass

  c::hidden_t a;
endmodule
