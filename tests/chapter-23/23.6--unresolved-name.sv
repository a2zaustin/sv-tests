// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/437


/*
:name: unresolved_hierarchical_name
:description: hierarchical reference to a name the instance does not declare
:tags: 23.6
:should_fail_because: the instance does not declare the referenced name
:unsynthesizable: 1
*/
module sub;
  logic [3:0] data;
endmodule

module top;
  logic [3:0] x;

  sub u();

  initial x = u.missing;
endmodule
