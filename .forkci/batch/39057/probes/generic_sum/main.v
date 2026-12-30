import left
import right

type Pair[T] = T | left.Item | right.Item

fn show[T](p Pair[T]) string {
	if p is left.Item {
		return 'left ${p.a}'
	}
	if p is right.Item {
		return 'right ${p.b}'
	}
	return 'other'
}

fn main() {
	println(show(Pair[int](left.Item{3})))
	println(show(Pair[int](right.Item{ b: 6 })))
	println(show(Pair[int](6)))
}
