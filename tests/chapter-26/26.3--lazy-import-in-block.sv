// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from LazyVerilog (https://github.com/lazyverilog/LazyVerilog), tests/test_name_resolution.cpp
// Copyright (c) 2025 LazyVerilog Contributors, MIT license, see tests/LICENSE.lazyverilog


/*
:name: lazy_import_in_block
:description: an import inside a block hides the module variable only in that block
:tags: 26.3
:type: simulation elaboration parsing
*/
package low;
  localparam int three = 30;
endpackage

module top;
  int three;

  initial begin
    int before_block, in_block, after_block;
    three = 3;
    before_block = three;
    begin
      import low::three;
      in_block = three;
    end
    after_block = three;
    $display(":assert: (%0d == 3)", before_block);
    $display(":assert: (%0d == 30)", in_block);
    $display(":assert: (%0d == 3)", after_block);
  end
endmodule
