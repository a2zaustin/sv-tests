// Copyright (C) 2019-2021  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC
//
// Based on https://github.com/aionhw/xezim/issues/1162
// Based on https://github.com/aionhw/xezim/issues/1247


/*
:name: intra_delay_pattern
:description: intra-assignment delay evaluates an assignment pattern before the delay and in the width of the target
:tags: 9.4.5
:type: simulation elaboration parsing
:unsynthesizable: 1
*/
module top;
	int src = 3;
	int arr [2] = '{0, 0};
	int mid = -1;
	int t = -1;
	logic [3:0] a = 4'hf;
	logic [3:0] b = 4'h1;
	logic [7:0] sum [2];

	initial begin
		arr = #4 '{src, 8};
		t = $time;
		sum = #1 '{a + b, 8'd2};
	end

	initial begin
		#1 src = 100;
		#1 mid = arr[0];
	end

	initial begin
		#10;
		$display(":assert: (%0d == 0)", mid);
		$display(":assert: (%0d == 4)", t);
		$display(":assert: (%0d == 3 and %0d == 8)", arr[0], arr[1]);
		$display(":assert: (%0d == 16 and %0d == 2)", sum[0], sum[1]);
	end
endmodule
