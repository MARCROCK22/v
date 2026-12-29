struct Box {}

fn (b Box) use[T](x T) int {
	$if T is ?int {
		return x or { -1 }
	} $else $if T is int {
		return x + 100
	} $else {
		return -2
	}
}

fn main() {
	mut o := ?int(3)
	b := Box{}
	f := fn [mut o, b] () {
		if o != none {
			println(b.use(o))
		}
	}
	f()
}
