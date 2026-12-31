// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/lazyverilog/LazyVerilog/issues/37


/*
:name: lazy_import_enum_type_only
:description: importing an enumeration type does not import its labels
:should_fail_because: only the enumeration type is imported, the label RUN is not visible
:tags: 26.3
*/
package mode_pkg;
  typedef enum logic {IDLE, RUN} mode_e;
endpackage

module top;
  import mode_pkg::mode_e;
  mode_e mode;
  initial mode = RUN;
endmodule
