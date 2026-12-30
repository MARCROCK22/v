// no operator of an element

struct Grid {
mut:
	v []int
}

fn (g Grid) [] (i int) int {
	return g.v[i]
}

fn (mut g Grid) []= (i int, v int) {
	g.v[i] = v
}

fn main() {
	mut o := ?[]Grid([Grid{[1, 2]}])
	if o != none {
		o[0][1] += 5
		println(o[0][1])
	}
}
