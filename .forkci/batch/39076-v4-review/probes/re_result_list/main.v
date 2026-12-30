fn id[T](x T) T {
	return x
}

fn run[T](o ?T) {
	if o != none {
		mut l := [id(o)]
		l << id(o)
		println(l.len)
	}
}

fn main() {
	run(?int(3))
}
