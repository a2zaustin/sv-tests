// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/624


/*
:name: const_lifetime
:description: const variables with an explicit lifetime in a procedural block
:tags: 6.20.6
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int last;
  int sum;

  initial begin
    for (int i = 0; i < 3; i++) begin
      const static int k = 10;
      const automatic int m = i + 1;
      last = m;
      sum += k * m;
    end
    $display(":assert: (%0d == 3)", last);
    $display(":assert: (%0d == 60)", sum);
  end
endmodule
