// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/483


/*
:name: integers_missing_digits
:description: a based literal without digits after the base
:should_fail_because: the value token of a based literal is required
:tags: 5.7.1
*/
module top;
  logic [7:0] a;
  initial a = 8'd;
endmodule
