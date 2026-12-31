// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim-core/issues/716


/*
:name: package_import_not_exported
:description: imported names are not visible through the importing package
:tags: 26.6
:should_fail_because: x is imported into p2 but not exported from it
*/
package p1;
  parameter int x = 3;
endpackage

package p2;
  import p1::x;
  parameter int y = x;
endpackage

module top;
  import p2::*;
  localparam int z = x;
endmodule
