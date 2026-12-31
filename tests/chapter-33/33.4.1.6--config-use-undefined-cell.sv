// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/735


/*
:name: config_use_undefined_cell
:description: use clause for an instance whose own cell has no definition
:tags: 33.4.1.6
:top_module: cfg
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module alt;
  int id = 2;
endmodule

module top;
  absent u();

  initial #1 $display(":assert: (%0d == 2)", top.u.id);
endmodule

config cfg;
  design top;
  instance top.u use alt;
endconfig
