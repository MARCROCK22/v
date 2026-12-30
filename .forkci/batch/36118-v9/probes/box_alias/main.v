module main

import lib

struct Ban {
	n int
}

fn (b Ban) check() string {
	return 'main${b.n}'
}

type Thing = Ban
type Kept = lib.Bound[Ban]

fn main() {
	a := lib.Anything(Thing(Ban{ n: 7 }))
	println('${lib.holds(a, Ban{})} ${lib.back(a, Ban{}).n}')
	c := lib.Checker(Kept(lib.Bound[Ban]{
		proto: Ban{ n: 8 }
	}))
	println('${lib.open(c, Ban{})} ${lib.proto(c, Ban{}).n}')
}
