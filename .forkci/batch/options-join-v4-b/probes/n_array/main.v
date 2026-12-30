fn kind[T](x T) string {
	_ = x
	return T.name
}

type Ids = []int

fn run(o ?Ids) {
	if o != none {
		println(kind(o))
	}
}

fn main() {
	run(?Ids(Ids([1])))
}
