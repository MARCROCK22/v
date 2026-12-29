fn run[T](x T) {
	fs := [fn [T](x T) []T {
		return [x]
	}, fn [T](x T) []T {
		return [x, x]
	}]
	for f in fs {
		println(f(x))
	}
	println(fs[1](x))
	f0 := fs[0]
	println(f0(x))
	pair := fn [T](x T) []T {
		return [x, x, x]
	}
	mut more := []fn (T) []T{}
	more << pair
	println(more[0](x))
	gs := [pair, pair]
	println(gs[1](x))
}

fn main() {
	run(1)
	run('s')
}
