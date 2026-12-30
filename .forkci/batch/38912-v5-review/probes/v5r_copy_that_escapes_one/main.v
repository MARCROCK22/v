struct Item {
mut:
	n int
}

fn collect(mut xs []Item) []&Item {
	mut refs := []&Item{}
	for mut x in xs {
		old := x
		n := 1
		x.n = 9
		if n == 1 {
			refs << &old
		}
	}
	return refs
}

fn main() {
	mut xs := [Item{1}, Item{2}]
	refs := collect(mut xs)
	println('${refs[0].n} ${refs[1].n} ${xs[0].n}')
}
