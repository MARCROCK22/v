struct Item {
	n int
}

fn show(v ?&Item) string {
	x := v or { return 'none' }
	return '${x.n}'
}

fn text(v &Item) string {
	return '${v.n}'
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
		if x != none {
			old := x
			n := 1
			println('${text(old)} ${text(x)} ${n}')
		}
		x = ?&Item(b)
		println(show(x))
	}
	f()
}
