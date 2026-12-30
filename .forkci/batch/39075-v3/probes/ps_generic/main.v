fn show[T](mut o ?[]T) {
	if o != none {
		println(o.str())
	}
}

fn main() {
	mut o := ?[]int([1, 2])
	show[int](mut o)
}
