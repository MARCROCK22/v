fn show[T](x T) {
	println('${T.name}: ${x}')
}

type Value = int | string

fn run[T](v T) {
	assert v is int
	show(v)
}

fn plain(v Value) {
	assert v is int
	show(v)
}

fn main() {
	run(Value(3))
	plain(Value(3))
}
