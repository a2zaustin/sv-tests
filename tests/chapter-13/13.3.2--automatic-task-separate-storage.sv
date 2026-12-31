// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3184


/*
:name: automatic_task_separate_storage
:description: overlapping calls of an automatic task have their own structure variables
:tags: 13.3.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct {
    int tag;
    int data[];
  } s_t;

  int got [1:3];

  task automatic delayed(int n);
    s_t s;
    s.data = new[1];
    s.data[0] = n * 10;
    #(n);
    got[n] = s.data[0];
  endtask

  initial begin
    fork
      delayed(1);
      delayed(2);
      delayed(3);
    join
    $display(":assert: (%0d == 10)", got[1]);
    $display(":assert: (%0d == 20)", got[2]);
    $display(":assert: (%0d == 30)", got[3]);
  end
endmodule
