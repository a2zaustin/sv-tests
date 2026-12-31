// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1358
// Based on https://github.com/aionhw/xezim/issues/351


/*
:name: implicit_static_initializer_inv
:description: an initialized static variable in a procedural block needs an explicit static keyword
:should_fail_because: svar is implicitly static and has an initializer without the static keyword
:tags: 6.21
*/
module top;
  initial begin
    int svar = 2;
    $display("%0d", svar);
  end
endmodule
