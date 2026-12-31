// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC


/*
:name: net_alias_part_select
:description: net alias with part-selects
:tags: 10.11
*/
module top(inout wire [31:0] w, inout wire [7:0] lsb, msb);
  alias w[7:0] = lsb;
  alias w[31:24] = msb;
endmodule
