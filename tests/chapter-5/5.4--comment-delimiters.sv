// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c05_lex.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: comment_delimiters
:description: comment delimiters have no meaning inside the other kind of comment, inside a block comment or inside a string
:tags: 5.4
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int a;
  string s;

  initial begin
    a = 1;  // a one-line comment is not affected by /*
    a = a + 1; /* a block comment is not affected by // and
    a = a + 10; /* does not nest */ a = a + 2;
    s = "/* text */ // text";
    $display(":assert: (%0d == 4)", a);
    $display(":assert: (%0d == 18)", s.len());
  end
endmodule
