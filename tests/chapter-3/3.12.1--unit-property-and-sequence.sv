// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/653


/*
:name: unit_property_and_sequence
:description: property and sequence declarations are allowed in the compilation-unit scope
:tags: 3.12.1
*/
sequence s_pair(a, b);
  a ##1 b;
endsequence

property p_follows(a, b);
  a |=> b;
endproperty

module top (input logic clk, input logic a, input logic b);
  assert property (@(posedge clk) p_follows(a, b));
  cover property (@(posedge clk) s_pair(a, b));
endmodule
