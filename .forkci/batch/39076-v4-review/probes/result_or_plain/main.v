fn id[T](x T) T {
	return x
}

fn run(o ?int) {
	if o != none {
		println(id(o) or { return })
	}
}

fn main() {
	run(?int(3))
}
