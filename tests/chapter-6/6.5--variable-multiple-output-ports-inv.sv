// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/306


/*
:name: variable_multiple_output_ports_inv
:description: a variable cannot be connected to the output ports of two instances
:should_fail_because: a variable is driven by the output ports of two instances
:tags: 6.5
*/
module source (output logic o);
  assign o = 1'b1;
endmodule

module top;
  logic v;
  source a (.o(v));
  source b (.o(v));
endmodule
