// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c28_mos.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: cmos_switches
:description: a cmos switch conducts when either of its controls is on
:tags: 28.9
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  logic d, n, p;
  wire c, rc;

  cmos  m1 (c, d, n, p);
  rcmos m2 (rc, d, n, p);

  initial begin
    d = 1;
    n = 0; p = 1; #1 $display(":assert: ('%b' == 'zz')", {c, rc});
    n = 1; p = 1; #1 $display(":assert: ('%b' == '11')", {c, rc});
    n = 0; p = 0; #1 $display(":assert: ('%b' == '11')", {c, rc});
    n = 1; p = 0; #1 $display(":assert: ('%b' == '11')", {c, rc});
    d = 0;        #1 $display(":assert: ('%b' == '00')", {c, rc});
    $display(":assert: ('%v' == 'St0')", c);
    $display(":assert: ('%v' == 'Pu0')", rc);
  end
endmodule
