// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2035


/*
:name: plusargs_absent
:description: a plusarg that is not given returns 0 and leaves the variable unchanged
:tags: 21.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int found;
  int i = 42;
  string s = "keep";

  initial begin
    found = $test$plusargs("SV_TESTS_ABSENT");
    $display(":assert: (%0d == 0)", found);
    found = $value$plusargs("SV_TESTS_ABSENT=%d", i);
    $display(":assert: ((%0d, %0d) == (0, 42))", found, i);
    found = $value$plusargs("SV_TESTS_ABSENT=%s", s);
    $display(":assert: ('%0d %s' == '0 keep')", found, s);
  end
endmodule
