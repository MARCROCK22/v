fn kind[T](x T) string {
	_ = x
	return T.name
}

type Id = int

fn run(o ?Id) {
	if o != none {
		println(kind(o))
	}
}

fn main() {
	run(?Id(Id(3)))
}
