@[params]
struct Options[T] {
mut:
	size  int = 3
	first T
}

@[params]
struct Plain {
mut:
	size int = 3
}

fn f[T](value T, given Options[T]) {
	mut options := given
	options.size++
	options.first = value
	println(options.size)
	println(options.first)
}

fn g[T](value T, given Plain) {
	mut options := given
	options.size++
	println(options.size)
	println(value)
}

fn main() {
	f(1, Options[int]{})
	g(1, size: 2)
}
