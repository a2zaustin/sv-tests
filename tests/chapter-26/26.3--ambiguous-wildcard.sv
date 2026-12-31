// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1542


/*
:name: ambiguous_wildcard_import
:description: reference to a name that two wildcard-imported packages declare
:tags: 26.3
:should_fail_because: the name is declared by two wildcard-imported packages
*/
package p1;
  typedef logic [2:0] size_t;
endpackage

package p2;
  typedef logic [3:0] size_t;
endpackage

module top;
  import p1::*;
  import p2::*;

  size_t s;
endmodule
