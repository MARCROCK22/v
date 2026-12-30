fn id[T](x T) T {
	return x
}

fn run(o ?int) {
	if o != none {
		mut y := id(o)
		y = none
		println(if y == none { 'none' } else { 'value' })
	}
}

fn main() {
	run(?int(3))
}
