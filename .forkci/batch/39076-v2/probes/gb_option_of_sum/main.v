fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

type Value = int | string

fn run[T](o ?T) {
	if o != none {
		println(kind(o))
		if o is int {
			show(o)
		}
	}
}

fn plain(o ?Value) {
	if o != none {
		println(kind(o))
		if o is int {
			show(o)
		}
	}
}

fn main() {
	run(?Value(Value(3)))
	plain(?Value(Value(3)))
}
