struct Circle[T] {
	r T
}

struct Square[T] {
	a T
}

type Shape[T] = Circle[T] | Square[T]

fn circle[T](r T) Circle[T] {
	return Circle[T]{r}
}

fn square[T](a T) Square[T] {
	return Square[T]{a}
}

fn shapes[T]() []Shape[T] {
	return [Shape[T](circle(T(1.5))), square(T(2.5))]
}

fn main() {
	for s in shapes[f32]() {
		match s {
			Circle[f32] { println('circle ${s.r}') }
			Square[f32] { println('square ${s.a}') }
		}
	}
}
