fn kind[T](x T) string {
	_ = x
	return T.name
}

type Id = int

fn run(o ?Id) {
	v := o or { return }
	println(kind(v))
}

fn main() {
	run(?Id(Id(3)))
}
