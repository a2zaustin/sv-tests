// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/25
// Based on https://github.com/aionhw/xezim/issues/1668


/*
:name: real_formats
:description: real number formats with width and precision
:tags: 21.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  real nz;

  initial begin
    $display(":assert: ('%.2f' == '3.14')", 3.14159);
    $display(":assert: ('%8.3f' == '  -1.500')", -1.5);
    $display(":assert: ('%-6.1f' == '2.5   ')", 2.5);
    $display(":assert: ('%.3e' == '1.235e+04')", 12345.678);
    $display(":assert: ('%g' == '0.0001')", 0.0001);
    $display(":assert: ('%g' == '1e+10')", 1.0e10);
    nz = $bitstoreal(64'h8000_0000_0000_0000);
    $display(":assert: ('%.1f' == '-0.0')", nz);
    $display(":assert: ('%g' == '-0')", nz);
  end
endmodule
