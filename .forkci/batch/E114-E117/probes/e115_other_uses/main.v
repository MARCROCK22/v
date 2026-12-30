type MaybeInt = ?int

fn show(o MaybeInt) {
	if o != none {
		n := o
		println(n)
		println(o.str())
		println([o])
	}
}

fn main() {
	show(MaybeInt(7))
}
