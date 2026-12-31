// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1716


/*
:name: statement_label_disable
:description: statement label before begin names the block and can be disabled
:tags: 9.3.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int x = 0;
	int y = 0;

	initial begin
		lbl: begin
			x = 1;
			disable lbl;
			x = 2;
		end
		y = 1;
	end

	initial begin
		#1;
		$display(":assert: (%0d == 1)", x);
		$display(":assert: (%0d == 1)", y);
	end
endmodule
