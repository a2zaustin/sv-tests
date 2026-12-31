// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2404
// Based on https://github.com/aionhw/xezim/issues/1321
// Based on https://github.com/aionhw/xezim/issues/1160


/*
:name: ref_write_visible_at_once
:description: a write through a ref argument is seen by the caller before the task returns
:tags: 13.5.2
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  bit busy;
  int woke, returned;

  task automatic clear(ref bit r);
    #5 r = 0;
    #20;
  endtask

  initial begin
    busy = 1;
    fork
      begin
        clear(busy);
        returned = $time;
      end
      begin
        wait (busy == 0);
        woke = $time;
      end
    join
    $display(":assert: (%0d == 5)", woke);
    $display(":assert: (%0d == 25)", returned);
  end
endmodule
