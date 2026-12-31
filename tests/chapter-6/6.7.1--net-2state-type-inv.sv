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
:name: net_2state_type_inv
:description: a net of a built-in net type cannot have a 2-state data type
:should_fail_because: the data type of a net is a 2-state type
:tags: 6.7.1
*/
module top;
  wire bit [3:0] w;
endmodule
