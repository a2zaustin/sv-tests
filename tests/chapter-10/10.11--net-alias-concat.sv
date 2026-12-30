// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC


/*
:name: net_alias_concat
:description: net alias with a concatenation
:tags: 10.11
*/
module top(inout wire [31:0] a, inout wire [31:0] b);
  alias {a[7:0], a[15:8], a[23:16], a[31:24]} = b;
endmodule
