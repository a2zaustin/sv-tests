// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2698
// Based on https://github.com/aionhw/xezim/issues/2732


/*
:name: coverage_control_functions
:description: coverage access functions and predefined coverage constants
:tags: 40.3
:unsynthesizable: 1
*/
module leaf(input logic go);
  int a;

  initial #1 if (go) a = 1;
endmodule

module top;
  int st, n, m;

  leaf u(1'b1);

  initial begin
    st = $coverage_control(`SV_COV_CHECK, `SV_COV_STATEMENT, `SV_COV_HIER, $root);
    if (st == `SV_COV_OK) begin
      st = $coverage_control(`SV_COV_START, `SV_COV_STATEMENT, `SV_COV_HIER, top.u);
      #5;
      n = $coverage_get(`SV_COV_STATEMENT, `SV_COV_MODULE, "leaf");
      m = $coverage_get_max(`SV_COV_STATEMENT, `SV_COV_MODULE, top.u);
    end
  end
endmodule
