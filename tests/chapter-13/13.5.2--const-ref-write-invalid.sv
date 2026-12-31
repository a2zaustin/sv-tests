// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// SPDX-License-Identifier: Apache-2.0
//
// Adapted from xezim (https://github.com/aionhw/xezim), tests/lrm/sv/c13_tf.sv
// Copyright the xezim contributors, Apache-2.0 license, see tests/LICENSE.xezim


/*
:name: const_ref_write_invalid
:description: a const ref argument cannot be modified in the subroutine
:should_fail_because: a const ref argument is read-only
:tags: 13.5.2
:type: elaboration
*/
module top;
  int x;

  function automatic void clear(const ref int a);
    a = 0;
  endfunction

  initial clear(x);
endmodule
