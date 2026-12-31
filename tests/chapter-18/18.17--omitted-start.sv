// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/849


/*
:name: random_18_17_omitted_start
:description: randsequence without a production name starts with the first production
:tags: 18.17
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int x;

  initial begin
    randsequence()
      first : second { x = x * 10; };
      second : { x = x + 3; };
      unused : { x = 99; };
    endsequence
    $display(":assert: (%0d == 30)", x);
  end
endmodule
