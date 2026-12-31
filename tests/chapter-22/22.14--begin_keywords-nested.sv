// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/573
// Based on https://github.com/aionhw/xezim/issues/608


/*
:name: begin_keywords_nested
:description: end_keywords restores the keyword set that was in effect before the matching begin_keywords
:tags: 22.14
*/
`begin_keywords "1800-2017"
`begin_keywords "1364-2001"
module old_style (input wire int, output wire logic);
  assign logic = ~int;
endmodule
`end_keywords

module top (input logic a, output logic y);
  old_style u (.\int (a), .\logic (y));
endmodule
`end_keywords
