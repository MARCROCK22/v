module main

import lib

struct Ban {
	n int
}

struct Fr {
	n int
}

struct P {
	mine Ban
	free Fr
	lib  lib.Ban
}

fn main() {
	println('${lib.fields(P{})} want lib')
	println('${lib.direct(Ban{})} ${lib.direct(lib.Ban{})} ${lib.direct(Fr{})} want false true false')
	println('${lib.list([Ban{}])} ${lib.list([lib.Ban{}])} want false true')
}
