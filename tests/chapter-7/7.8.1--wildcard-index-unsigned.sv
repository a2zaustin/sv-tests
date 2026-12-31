// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1663


/*
:name: wildcard_index_unsigned
:description: wildcard indexes of different sizes and signs name the same entry
:tags: 7.8.1
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;

int w[*];
logic signed [3:0] s = -1;
byte b = 15;

initial begin
	w[s] = 1;
	$display(":assert: ((%0d == 1) and (%0d == 1))", w.num(), w[32'd15]);
	w[b]++;
	w[64'd15] += 3;
	$display(":assert: ((%0d == 1) and (%0d == 5))", w.num(), w[4'hf]);
	w["A"] = 7;
	$display(":assert: ((%0d == 2) and (%0d == 7))", w.num(), w[8'h41]);
	$display(":assert: (%0d == 0)", w.exists(-1));
end

endmodule
