module main

import lib

struct Ban {
	n int
}

struct Zed {
	n int
}

fn main() {
	w := lib.wrap(Ban{ n: 1 })
	l := lib.wrap(lib.Ban{})
	z := lib.wrap(Zed{ n: 2 })
	d := lib.Invoker(lib.Bound[Ban]{ proto: Ban{ n: 3 } })
	println('${w is lib.Bound[Ban]} ${d is lib.Bound[Ban]} ${z is lib.Bound[Zed]} ${l is lib.Bound[lib.Ban]} want all true')
	println('${l is lib.Bound[Ban]} ${w is lib.Bound[lib.Ban]} ${d is lib.Bound[lib.Ban]} ${z is lib.Bound[Ban]} want all false')
	if w is lib.Bound[Ban] {
		println(w.proto.n)
	}
	match w {
		lib.Bound[Ban] { println('m ${w.proto.n}') }
		else { println('else') }
	}
	println((w as lib.Bound[Ban]).proto.n)
}
