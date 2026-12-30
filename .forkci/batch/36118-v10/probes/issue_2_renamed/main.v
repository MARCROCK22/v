module main

import lib

struct Kick2 {
	n int
}

fn main() {
	lib.collect([Kick2{ n: 7 }], fn (b Kick2, s string) {
		println('${b.n} ${s}')
	})
}
