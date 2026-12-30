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

fn f(value int, given Options[int]) {
	mut options := given
	options.size++
	options.first = value
	println(options.size)
	println(options.first)
}

fn g(value int, given Plain) {
	mut options := given
	options.size++
	println(options.size)
	println(value)
}

fn main() {
	f(1, Options[int]{})
	g(1, size: 2)
}
