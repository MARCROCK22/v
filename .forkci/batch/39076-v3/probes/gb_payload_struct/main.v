fn kind[T](x T) string {
	_ = x
	return T.name
}

struct Doc {
	x int
	name string
}

fn run[T](o ?T) {
	if o != none {
		println(kind(o))
	}
}

fn main() {
	run(?Doc(Doc{
				x: 1
				name: 'n'
			}))
}
