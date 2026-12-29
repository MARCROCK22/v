module main

import lib

struct Ban {
	n int
}

struct Free {
	n int
}

fn main() {
	println('d1free ${lib.d1(Free{})} want true m - -')
	println('d3free ${lib.d3([Free{}])} want true false')
	println('d4free ${lib.d4({'a': Free{}})} want true false')
	println('d2free ${lib.d2(Free{ n: 3 }).n} want 3')

	w := lib.wrap(Ban{})
	l := lib.wrap(lib.Ban{})
	println('b1 ${lib.b1(Ban{})} ${lib.b1(lib.Ban{})} want false true')
	println('b2 ${lib.b2(w, Ban{})} | ${lib.b2(l, Ban{})} | ${lib.b2(w, lib.Ban{})} | ${lib.b2(l, lib.Ban{})} want true false | false true | false false | true true')
	println('b3 ${lib.b3(w, Ban{})} | ${lib.b3(l, Ban{})} | ${lib.b3(w, lib.Ban{})} | ${lib.b3(l, lib.Ban{})} want false true | true false | false false | true true')
	println('d1 ${lib.d1(Ban{})} want true m - -')
	println('d1 ${lib.d1(lib.Ban{})} want true m - L')
	println('d1 ${lib.d1(5)} want true m - -')
	println('d2 ${lib.d2(Ban{ n: 4 }).n} want 4')
	println('d3 ${lib.d3([Ban{}])} | ${lib.d3([lib.Ban{}])} want true false | true true')
	println('d4 ${lib.d4({'a': Ban{}})} | ${lib.d4({'a': lib.Ban{}})} want true false | true true')
}
