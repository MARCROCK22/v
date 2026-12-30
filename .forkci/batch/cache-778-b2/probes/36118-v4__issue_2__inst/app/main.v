module main

import lib

struct Ban {
	n int
}

fn main() {
	lib.collect([Ban{ n: 7 }], fn (b Ban, s string) {
		println('${b.n} ${s}')
	})
}
