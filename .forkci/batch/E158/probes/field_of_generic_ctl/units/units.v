module units

pub type Degree = f64

struct Holder[T] {
	value T
}

pub fn holders[T](a T, b T) bool {
	return Holder[T]{a} == Holder[T]{b}
}
