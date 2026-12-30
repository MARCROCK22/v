fn kind[T](x T) string {
	_ = x
	return T.name
}

fn run[T](o ?T, p ?T) {
	if o != none {
		g := fn [T] (o ?T) string {
			return kind(o)
		}
		println(g(p))
	}
}

fn main() {
	run(?int(3), ?int(4))
}
