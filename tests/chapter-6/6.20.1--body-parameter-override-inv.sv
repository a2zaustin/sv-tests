// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1638


/*
:name: body_parameter_override_inv
:description: a parameter in the body of a module with a parameter port list is a local parameter
:should_fail_because: B is a local parameter because the module has a parameter port list
:tags: 6.20.1
*/
module child #(parameter int A = 1);
  parameter int B = 2;
endmodule

module top;
  child #(.B(3)) u ();
endmodule
