// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/199


/*
:name: defparam_localparam
:description: defparam of a local parameter
:tags: 23.10.1
:should_fail_because: a local parameter cannot be modified by defparam
*/
module sub #(parameter int A = 0)(output int y);
  localparam int L = 1;
  assign y = A + L;
endmodule

module top(output int y);
  sub u(y);
  defparam u.L = 9;
endmodule
