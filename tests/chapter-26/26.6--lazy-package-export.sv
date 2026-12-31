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
:name: lazy_package_export
:description: names a package imports and exports are visible through that package
:tags: 26.6
:type: simulation elaboration parsing
*/
package low;
  localparam int one = 1;
  localparam int two = 2;
  function automatic int ten();
    return 10;
  endfunction
endpackage

package mid;
  import low::*;
  export *::*;
  function automatic int eleven();
    return ten() + one;
  endfunction
endpackage

package sel;
  import low::two;
  export low::two;
endpackage

module top;
  import mid::*;

  initial begin
    $display(":assert: (%0d == 10)", ten());
    $display(":assert: (%0d == 10)", mid::ten());
    $display(":assert: (%0d == 1)", mid::one);
    $display(":assert: (%0d == 11)", eleven());
    $display(":assert: (%0d == 2)", sel::two);
  end
endmodule
