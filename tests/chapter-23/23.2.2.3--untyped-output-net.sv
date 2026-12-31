// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1543


/*
:name: untyped_output_port_is_net
:description: an output port without a data type is a net
:tags: 23.2.2.3
:should_fail_because: output port without a data type is a net and cannot be assigned procedurally
*/
module top(input logic a, output q);
  always_comb q = a;
endmodule
