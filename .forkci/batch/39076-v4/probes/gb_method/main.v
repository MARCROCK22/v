fn kind[T](x T) string {
	_ = x
	return T.name
}

struct Printer {}

fn (p Printer) kind[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	p := Printer{}
	if o != none {
		println(p.kind(o))
	}
}

fn plain(o ?int) {
	p := Printer{}
	if o != none {
		println(p.kind(o))
	}
}

fn main() {
	run(?int(3))
	plain(?int(3))
}
