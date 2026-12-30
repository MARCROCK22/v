fn show[T](mut o ?T) {
	if o != none {
		p := &o
		println(*p)
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show(mut o)
}
