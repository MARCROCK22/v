
fn use[T](x T) int {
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
	f := fn [mut o] () {
		if o != none {
			println(use(o))
		}
	}
	f()
}
