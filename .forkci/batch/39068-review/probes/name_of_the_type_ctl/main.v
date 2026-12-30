struct Tag[T] {
	name string
	x    T
}

fn tag[T](x T) Tag[T] {
	return Tag[T]{T.name, x}
}

fn direct[T]() Tag[T] {
	return tag(T(1.5))
}

fn listed[T]() []Tag[T] {
	return [tag(T(1.5))]
}

fn main() {
	println('${direct[f32]().name} ${direct[f32]().x}')
	println('${listed[f32]()[0].name} ${listed[f32]()[0].x}')
	println('${listed[f64]()[0].name} ${listed[f64]()[0].x}')
}
