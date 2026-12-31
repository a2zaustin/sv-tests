// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1872


/*
:name: nonblocking_automatic_select_illegal
:description: nonblocking assignment to a bit of an automatic variable
:should_fail_because: automatic variables cannot be written with nonblocking assignments
:tags: 10.4.2
*/
module top;
  initial begin
    automatic logic [3:0] v = 4'h0;
    v[0] <= 1'b1;
  end
endmodule
