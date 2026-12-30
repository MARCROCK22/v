fn f(o ?int) {
	if o != none {
		y := o
		println(y + 1)
	}
}

fn main() {
	f(3)
}
