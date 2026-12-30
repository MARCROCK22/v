module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.idx(Ban{}) == typeof[Ban]().idx)
	println(lib.idx(lib.Ban{}) == typeof[lib.Ban]().idx)
}
