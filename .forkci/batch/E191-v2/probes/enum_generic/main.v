import aaa
import value { Box }

fn make[T](v T) Box[T] {
	return Box[T]{
		v: v
		n: .red
	}
}

fn main() {
	b := make(1)
	println(b.n)
	println(aaa.f())
	println(value.get().v)
}
