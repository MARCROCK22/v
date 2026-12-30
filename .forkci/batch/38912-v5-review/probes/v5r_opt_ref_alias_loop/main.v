struct Item {
	n int
}

type Ref = &Item

fn show(v ?Ref) string {
	x := v or { return 'none' }
	return '${x.n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut xs := [?Ref(Ref(a))]
	for mut x in xs {
		old, n := x, 1
		x = ?Ref(Ref(b))
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
