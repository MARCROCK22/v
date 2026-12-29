module main

import lib

struct Ban {
	n int
}

fn main() {
	lib.collect([Ban{ n: 7 }], fn (b Ban, s string) {
		println('${b.n} ${s}')
	})
	println(lib.plain(Ban{ n: 1 })().n)
	println(lib.arr([Ban{ n: 2 }])().n)
	println(lib.ret(Ban{ n: 3 }, fn (b Ban) Ban {
		return Ban{b.n + 1}
	})().n)
	println(lib.opt(Ban{ n: 3 }, fn (b ?Ban) bool {
		return b != none
	})())
	println(lib.list(Ban{ n: 3 }, fn (b []Ban) int {
		return b[0].n
	})())
	println(lib.mapf(Ban{ n: 3 }, fn (b map[string]Ban) int {
		return b['a'].n
	})())
	println(lib.ptr(&Ban{ n: 9 }, fn (b &Ban) int {
		return b.n
	})())
	println(lib.own(lib.Ban{ reason: 'r' }, fn (b lib.Ban) string {
		return b.reason
	})())
	println(lib.ret(lib.Ban{ reason: 'q' }, fn (b lib.Ban) lib.Ban {
		return b
	})().reason)
}
