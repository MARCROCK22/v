fn show[T](x T) {
	println('${T.name}: ${x}')
}

type Value = int | string

fn run[T](v T) {
	if v !is int {
		return
	}
	show(v)
}

fn plain(v Value) {
	if v !is int {
		return
	}
	show(v)
}

fn main() {
	run(Value(3))
	plain(Value(3))
}
