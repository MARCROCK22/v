module main

import lib

struct Ban {
	n int
}

type Act = lib.Bound[map[string]Ban] | lib.Free

fn main() {
	ban := Ban{
		n: 7
	}
	other := Ban{
		n: 1
	}
	bound := lib.Bound[map[string]Ban]{
		proto: {
		'a': ban
	}
	}
	println(lib.as_it(Act(bound), other).n)
}
