struct Item {
	n int
}

fn show(v [2]&Item) string {
	return '${v[0].n}${v[1].n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := [a, b]!
	f := fn [mut x, a, b] () {
		old := x
		n := 1
		x = [b, b]!
		println('${show(old)} ${show(x)} ${n}')
	}
	f()
}
