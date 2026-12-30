fn show[T](x T) {
	println('${T.name}: ${x}')
}

fn kind[T](x T) string {
	_ = x
	return T.name
}

type Value = int | string

fn run[T](v T) {
	if v is int {
		show(v)
	}
	println(kind(v))
}

fn plain(v Value) {
	if v is int {
		show(v)
	}
	println(kind(v))
}

fn main() {
	run(Value(3))
	plain(Value(3))
}
