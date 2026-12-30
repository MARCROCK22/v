fn show(mut o ?[]int) {
	if o != none {
		o << 3
		s := o.str()
		o << 4
		println(s)
		println(o.str())
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
