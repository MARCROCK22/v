struct Item {
	n int
}

fn show(v ?&Item) string {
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
	mut x := ?&Item(a)
	f := fn [mut x, a, b] () {
		g := fn [mut x, a, b] () {
			old := x
			n := 1
			x = ?&Item(b)
			println('${show(old)} ${show(x)} ${n}')
		}
		g()
	}
	f()
}
