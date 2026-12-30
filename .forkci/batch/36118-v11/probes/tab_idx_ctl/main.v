module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.idx(Zan{}) == typeof[Zan]().idx)
	println(lib.idx(lib.Ban{}) == typeof[lib.Ban]().idx)
}
