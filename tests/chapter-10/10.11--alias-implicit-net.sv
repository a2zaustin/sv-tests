// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1871


/*
:name: net_alias_implicit_net
:description: alias statement implicitly declares an undeclared net
:tags: 10.11
:type: simulation elaboration parsing
*/
module top;
  wire a;
  alias a = implied;
  assign a = 1'b1;
  initial #1 $display(":assert: ('%b' == '1')", implied);
endmodule
