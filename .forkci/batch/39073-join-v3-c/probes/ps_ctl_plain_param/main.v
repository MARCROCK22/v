fn show(o ?[]int, f ?[2]int) {
	if o != none {
		println(o.str())
	}
	if f != none {
		println(f.str())
	}
}

fn main() {
	show([1, 2], [1, 2]!)
}
