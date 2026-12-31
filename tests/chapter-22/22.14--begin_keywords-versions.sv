// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_preproc_kwd.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: begin_keywords_versions
:description: each version specifier reserves only the keywords of its standard
:tags: 22.14
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
`begin_keywords "1364-1995"
module kw_1995 (y);
  output [7:0] y;
  reg [7:0] signed;
  initial signed = 1;
  assign y = signed;
endmodule
`end_keywords

`begin_keywords "1364-2001-noconfig"
module kw_2001_noconfig (output [7:0] y);
  reg [7:0] instance;
  initial instance = 2;
  assign y = instance;
endmodule
`end_keywords

`begin_keywords "1364-2005"
module kw_2005 (output [7:0] y);
  reg [7:0] logic;
  initial logic = 3;
  assign y = logic;
endmodule
`end_keywords

`begin_keywords "1800-2005"
module kw_sv2005 (output logic [7:0] y);
  logic [7:0] checker;
  initial checker = 4;
  assign y = checker;
endmodule
`end_keywords

`begin_keywords "1800-2009"
module kw_sv2009 (output logic [7:0] y);
  logic [7:0] soft;
  initial soft = 5;
  assign y = soft;
endmodule
`end_keywords

module top;
  logic [7:0] a, b, c, d, e;
  kw_1995 u1 (.y(a));
  kw_2001_noconfig u2 (.y(b));
  kw_2005 u3 (.y(c));
  kw_sv2005 u4 (.y(d));
  kw_sv2009 u5 (.y(e));

  initial begin
    #1;
    $display(":assert: (%0d == 1)", a);
    $display(":assert: (%0d == 2)", b);
    $display(":assert: (%0d == 3)", c);
    $display(":assert: (%0d == 4)", d);
    $display(":assert: (%0d == 5)", e);
  end
endmodule
