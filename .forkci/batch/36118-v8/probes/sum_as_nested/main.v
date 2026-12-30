module main

import lib

struct Ban {
	n int
}

type Act = lib.Bound[lib.Bound[Ban]] | lib.Free

fn main() {
	ban := Ban{
		n: 7
	}
	other := Ban{
		n: 1
	}
	bound := lib.Bound[lib.Bound[Ban]]{
		proto: lib.Bound[Ban]{
		proto: ban
	}
	}
	println(lib.as_it(Act(bound), other).n)
}
