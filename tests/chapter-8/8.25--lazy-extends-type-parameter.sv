// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Adapted from LazyVerilog (https://github.com/lazyverilog/LazyVerilog), tests/test_rename_complete.cpp
// Copyright (c) 2025 LazyVerilog Contributors, MIT license, see tests/LICENSE.lazyverilog


/*
:name: lazy_extends_type_parameter
:description: class that extends its type parameter, applied twice, with super calls through every level
:tags: 8.25
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
class comp;
  virtual function int build();
    return 1;
  endfunction
endclass

class drv extends comp;
  virtual function int build();
    return super.build() + 10;
  endfunction
endclass

virtual class mixin #(type BASE = comp, int K = 0) extends BASE;
  virtual function int build();
    return super.build() + K;
  endfunction
endclass

class leaf extends mixin #(mixin #(drv, 100), 1000);
  virtual function int build();
    return super.build() + 10000;
  endfunction
endclass

module top;
  initial begin
    leaf l;
    comp h;
    l = new;
    h = l;
    $display(":assert: (%0d == 11111)", h.build());
  end
endmodule
