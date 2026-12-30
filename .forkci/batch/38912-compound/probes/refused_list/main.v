struct Plain {
	x int
}

fn main() {
	mut o := ?[]int([1])
	if o != none {
		o += [2]
	}
}
