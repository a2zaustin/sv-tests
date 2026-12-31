// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/3160
// Based on https://github.com/aionhw/xezim/issues/2353


/*
:name: foreach_enum_index
:description: a foreach variable over an associative array has the index type, here an enum
:tags: 12.7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef enum { ADD, SUB, SLL } op_e;
  typedef enum { ROM, SRAM, DRAM } mem_e;

  class cfg_c;
    int size [mem_e];
  endclass

  class env_c;
    cfg_c cfg = new;
  endclass

  env_c env;
  op_e op = SUB;
  string names [3];
  int visits;

  initial begin
    env = new;
    env.cfg.size[ROM] = 1;
    env.cfg.size[DRAM] = 1;
    foreach (env.cfg.size[m]) begin
      #1;
      names[m] = m.name();
      visits++;
    end
    $display(":assert: (%0d == 2)", visits);
    $display(":assert: ('%s' == 'ROM')", names[0]);
    $display(":assert: ('%s' == 'DRAM')", names[2]);
    $display(":assert: ('%s' == 'SUB')", op.name());
  end
endmodule
