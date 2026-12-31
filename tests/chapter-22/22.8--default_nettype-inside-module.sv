// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_lint_implicit_def_bad.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: default_nettype_inside_module
:description: default_nettype inside a module
:should_fail_because: the default_nettype directive can be used only outside of design elements
:tags: 22.8
*/
module top;
`default_nettype none
endmodule
