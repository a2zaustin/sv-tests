// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/832


/*
:name: constant_expr_time_function_illegal
:description: simulation time function in a constant expression
:should_fail_because: $realtime is not a constant function and cannot be used in a constant expression
:tags: 11.2.1
*/
module top;
  localparam int N = int'($realtime) + 3;
endmodule
