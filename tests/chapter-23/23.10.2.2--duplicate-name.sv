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
:name: duplicate_named_parameter
:description: parameter assigned twice by name on one instance
:tags: 23.10.2.2
:should_fail_because: a parameter name can be used only once in a parameter value assignment
*/
module sub #(parameter int A = 0)(output int y);
  assign y = A;
endmodule

module top(output int y);
  sub #(.A(1), .A(2)) u(y);
endmodule
