type MaybeInt = ?int

fn show(o MaybeInt) {
	if o != none {
		println(o)
	}
}

fn main() {
	show(7)
}
