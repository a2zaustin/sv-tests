// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_sys_sformat.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: sformatf_format_variable
:description: format string computed at run time
:tags: 21.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  string fmt, s;

  function automatic string sized(input int width, input int v);
    string f;
    $sformat(f, "%0d'h%%0%0dh", width, (width - 1) / 4 + 1);
    return $sformatf(f, v);
  endfunction

  initial begin
    fmt = "%0d-%s";
    s = $sformatf(fmt, 7, "x");
    $display(":assert: ('%s' == '7-x')", s);
    s = $sformatf({fmt, "-%b"}, 7, "x", 2'b10);
    $display(":assert: ('%s' == '7-x-10')", s);
    s = sized(14, 224);
    $display(":assert: (\"%s\" == \"14'h00e0\")", s);
  end
endmodule
