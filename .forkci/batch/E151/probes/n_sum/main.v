fn kind[T](x T) string {
	_ = x
	return T.name
}

type Id = int

type Sum = Id | string

fn run(o Sum) {
	if o is Id {
		println(kind(o))
	}
}

fn main() {
	run(Sum(Id(3)))
}
