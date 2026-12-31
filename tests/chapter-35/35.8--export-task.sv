// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/204
// Based on https://github.com/aionhw/xezim/issues/279


/*
:name: dpi_export_task
:description: imported context task and exported tasks that consume time
:tags: 35.8
:unsynthesizable: 1
*/
module top;
  import "DPI-C" context task c_run(input int n, output int result);
  export "DPI-C" task sv_wait;
  export "DPI-C" sv_join = task fork_join;

  int r;

  task sv_wait(input int n);
    repeat (n) #1;
  endtask

  task automatic fork_join(output int o);
    fork
      #2;
      #3;
    join
    o = 1;
  endtask

  initial c_run(3, r);
endmodule
