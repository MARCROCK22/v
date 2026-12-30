import units

struct Empty {}

type Perhaps[T] = Empty | T

fn main() {
	println(units.same(Perhaps[int](1), Perhaps[int](1)))
	println(units.same(Perhaps[int](1), Perhaps[int](2)))
}
