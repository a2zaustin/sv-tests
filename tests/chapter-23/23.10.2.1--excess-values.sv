// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/818
// Based on https://github.com/aionhw/xezim-core/issues/145


/*
:name: excess_ordered_parameter_values
:description: more ordered parameter values than the module has parameters
:tags: 23.10.2.1
:should_fail_because: the module has only one parameter
*/
module sub #(parameter int A = 0)(output int y);
  assign y = A;
endmodule

module top(output int y);
  sub #(1, 2) u(y);
endmodule
