fn kind[T](x T) string {
	_ = x
	return T.name
}

struct Point {}

type Pt = Point

fn run(o ?Pt) {
	if o != none {
		println(kind(o))
	}
}

fn main() {
	run(?Pt(Pt(Point{})))
}
