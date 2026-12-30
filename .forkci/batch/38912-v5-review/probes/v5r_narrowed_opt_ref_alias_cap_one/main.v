struct Item {
	n int
}

type Ref = &Item

fn show(v ?Ref) string {
	x := v or { return 'none' }
	return '${x.n}'
}

fn text(v Ref) string {
	return '${v.n}'
}

fn main() {
	a := &Item{
		n: 1
	}
	b := &Item{
		n: 2
	}
	mut x := ?Ref(Ref(a))
	f := fn [mut x, a, b] () {
		if x != none {
			old := x
			n := 1
			println('${text(old)} ${text(x)} ${n}')
		}
		x = ?Ref(Ref(b))
		println(show(x))
	}
	f()
}
