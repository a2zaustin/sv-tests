// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2148


/*
:name: dpi_same_c_name_packages
:description: the same C name used by imports and exports of different packages
:tags: 35.4
:unsynthesizable: 1
*/
package pa;
  import "DPI-C" context c_call = function int call_a(input int i);
  export "DPI-C" function who;

  function int who();
    return 1;
  endfunction
endpackage

package pb;
  import "DPI-C" context c_call = function int call_b(input int i);
  export "DPI-C" function who;

  function int who();
    return 2;
  endfunction
endpackage

module top;
  int a, b;

  initial begin
    a = pa::call_a(1);
    b = pb::call_b(2);
  end
endmodule
