import lib

struct Elm[T] {
	val T
	m   int
}

pub fn Elm.new[T](val T) Elm[T] {
	return Elm[T]{
		val: val
		m:   1
	}
}

fn main() {
	println(lib.f())
	println(Elm.new('a').m)
	println(Elm.new[int](2).m)
}
