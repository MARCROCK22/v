fn show(o ?int) {
	if o != none {
		n := o
		println(n)
		println(o.str())
		println([o])
	}
}

fn main() {
	show(?int(7))
}
