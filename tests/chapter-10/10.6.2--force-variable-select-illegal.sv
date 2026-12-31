// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1873
// Based on https://github.com/aionhw/xezim/issues/2545


/*
:name: force_variable_select_illegal
:description: force of a bit-select of a variable
:should_fail_because: the target of a force cannot be a bit-select of a variable
:tags: 10.6.2
*/
module top;
  logic [3:0] v;
  initial force v[0] = 1'b1;
endmodule
