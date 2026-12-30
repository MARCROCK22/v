struct Box {}

struct Q {
	a int
}

fn (b Box) show[T](x T) string {
	return '${x}'
}

fn main() {
	mut o := ?Q(Q{7})
	b := Box{}
	f := fn [mut o, b] () {
		if o != none {
			println(b.show(o).len > 0)
		}
	}
	f()
}
