// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/150


/*
:name: mixed_parameter_list
:description: parameter value assignment with ordered and named values
:tags: 23.10.2
:should_fail_because: ordered and named parameter values cannot be mixed in one instance
*/
module sub #(parameter int A = 0, parameter int B = 0)(output int y);
  assign y = A + B;
endmodule

module top(output int y);
  sub #(1, .B(2)) u(y);
endmodule
