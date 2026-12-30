fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run(all []?int) {
	for x in all {
		if x == none {
			continue
		}
		println(kind(x))
	}
}

fn main() {
	run([?int(1), none, 2])
}
