fn id[T](x T) T {
	return x
}

fn run[T](o ?T) {
	if o != none {
		mut y := ?T(id(o))
		y = none
		println(if y == none { 'none' } else { 'value' })
	}
}

fn main() {
	run(?int(3))
}
