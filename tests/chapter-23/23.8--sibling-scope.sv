// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/712


/*
:name: upward_name_below_sibling
:description: a scope that exists only below a sibling instance is not found by an upward reference
:tags: 23.8
:should_fail_because: no scope named b is found in the module or in the scopes above it
:unsynthesizable: 1
*/
module leaf;
  logic y;
endmodule

module other;
  leaf b();
endmodule

module user;
  logic x;
  initial x = b.y;
endmodule

module top;
  user u();
  other o();
endmodule
