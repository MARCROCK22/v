fn id[T](x T) T {
	return x
}

fn run[T](o ?T) ?T {
	if o != none {
		return id(o)
	}
	return none
}

fn main() {
	println(run(?int(3)) or { -1 })
	println(run(?int(none)) or { -1 })
}
