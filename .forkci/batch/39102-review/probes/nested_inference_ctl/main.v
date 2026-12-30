@[generated]
module main

struct Common {
	n int
}

struct Box[T] {
	v T
}

fn make(n int) Common {
	return Common{n}
}

fn pack[T](v T) Box[T] {
	return Box[T]{v}
}

fn unpack[T](b Box[T]) T {
	return b.v
}

fn through[T](v T) T {
	return unpack(pack(v))
}

fn each[T](list []T, f fn (T) int) int {
	mut sum := 0
	for x in list {
		sum += f(x)
	}
	return sum
}

fn number(g Common) int {
	return g.n
}

fn main() {
	println(through(make(2)).n)
	println(unpack(unpack(pack(pack(make(3))))).n)
	println(each([make(4), make(5)], number))
	println(through([make(6)])[0].n)
	println(through({
		'a': make(7)
	})['a'].n)
}
