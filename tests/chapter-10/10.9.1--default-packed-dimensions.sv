// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1343
// Based on https://github.com/aionhw/xezim/issues/771


/*
:name: array_pattern_default_packed_dimensions
:description: default key applied recursively to multidimensional packed elements
:tags: 10.9.1
:type: simulation elaboration parsing
*/
module top;
  logic [15:0]          simple [2];
  logic [1:0][7:0]      multi  [2];
  logic [1:0][1:0][3:0] packed_only;

  initial begin
    simple = '{default: 16'hbeef};
    multi = '{default: 16'hbeef};
    packed_only = '{default: 8'h3c};
    // a simple bit vector element takes the whole value
    $display(":assert: ('%h %h' == 'beef beef')", simple[0], simple[1]);
    // otherwise each innermost packed vector takes the value
    $display(":assert: ('%h %h' == 'efef efef')", multi[0], multi[1]);
    $display(":assert: ('%h' == 'cccc')", packed_only);
  end
endmodule
