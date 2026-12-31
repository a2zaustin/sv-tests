// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from Verilator (https://github.com/verilator/verilator), test_regress/t/t_config_hier.v
// Placed in the public domain by its author, CC0-1.0


/*
:name: hierarchical_config
:description: instance bound to another configuration
:tags: 33.4.2
:top_module: cfg
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module leaf;
  int id = 1;
endmodule

module alt;
  int id = 2;
endmodule

module mid;
  leaf l();
endmodule

module top;
  mid a();
  mid b();

  initial #1 $display(":assert: ((%0d == 2) and (%0d == 1))", a.l.id, b.l.id);
endmodule

config mid_cfg;
  design mid;
  instance mid.l use alt;
endconfig

config cfg;
  design top;
  instance top.a use mid_cfg : config;
endconfig
