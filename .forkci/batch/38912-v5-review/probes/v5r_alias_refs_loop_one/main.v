struct Item {
	n int
}

type Ref = &Item

fn show(v []Ref) string {
	return '${v.len}${v[0].n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut xs := [[Ref(a)]]
	for mut x in xs {
		old := x
		n := 1
		x = [Ref(b), Ref(b)]
		println('${show(old)} ${show(x)} ${n}')
	}
	println(show(xs[0]))
}
