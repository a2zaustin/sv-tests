// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/2442
// Based on https://github.com/aionhw/xezim/issues/2441


/*
:name: foreach_variable_hides_outer
:description: a foreach variable of a structure type hides a module variable of the same name
:tags: 12.7.3
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  typedef struct {
    int a;
    int b;
  } key_t;

  int m [key_t];
  key_t k = '{4, 3};
  int i = 77;
  int member, element;

  initial begin
    m[k] = 5;
    foreach (m[i]) begin
      member = i.b;
      element = m[i];
    end
    $display(":assert: (%0d == 3)", member);
    $display(":assert: (%0d == 5)", element);
    $display(":assert: (%0d == 77)", i);
  end
endmodule
