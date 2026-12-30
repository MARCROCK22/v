import units

struct Empty {}

type Maybe[T] = Empty | T

fn main() {
	println(units.same(Maybe[int](1), Maybe[int](1)))
	println(units.same(Maybe[int](1), Maybe[int](2)))
}
