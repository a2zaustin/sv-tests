// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1004
// Based on https://github.com/aionhw/xezim/issues/1006


/*
:name: unpacked_concat_subroutine_argument
:description: unpacked array concatenation passed to queue and fixed-size array arguments
:tags: 10.10
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
  int q[$];
  int two[2] = '{1, 2};

  // decimal digits of the elements, after a leading 9
  function automatic int queue_digits(input int f[$]);
    queue_digits = 9;
    foreach (f[i]) queue_digits = queue_digits * 10 + f[i];
  endfunction
  function automatic int up(input int f[4]);
    return f[0] * 1000 + f[1] * 100 + f[2] * 10 + f[3];
  endfunction
  function automatic int down(input int f[3:0]);
    return f[3] * 1000 + f[2] * 100 + f[1] * 10 + f[0];
  endfunction

  initial begin
    q = {3, 4, 5};
    $display(":assert: (%0d == 9345)", queue_digits({q}));
    $display(":assert: (%0d == 93456)", queue_digits({q, 6}));
    $display(":assert: (%0d == 912)", queue_digits({two}));
    $display(":assert: (%0d == 9)", queue_digits({}));
    $display(":assert: (%0d == 1278)", up({two, 7, 8}));
    $display(":assert: (%0d == 1278)", down({two, 7, 8}));
  end
endmodule
