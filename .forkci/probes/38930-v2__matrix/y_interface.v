module main

interface Named {
	size() int
}

struct YPlain {
	n int
}

fn (p YPlain) size() int {
	return p.n
}

fn case_y_interface(round int) {
	thing := Named(YPlain{round})
	for _ in 0 .. 3 {
		cb := fn [thing] () int {
			return thing.size()
		}
		check(cb() == round, 1)
	}
}
