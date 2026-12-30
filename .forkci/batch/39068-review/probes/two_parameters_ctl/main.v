struct Mix[A, B] {
	a A
	b B
}

fn mix[A, B](a A, b B) Mix[A, B] {
	return Mix[A, B]{a, b}
}

fn listed[T]() []Mix[T, int] {
	return [mix(T(1.5), 2)]
}

fn turned[T]() []Mix[int, T] {
	return [mix(2, T(1.5))]
}

fn main() {
	println('${listed[f32]()[0].a} ${listed[f32]()[0].b}')
	println('${turned[f32]()[0].a} ${turned[f32]()[0].b}')
	println('${turned[f64]()[0].a} ${turned[f64]()[0].b}')
}
