struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) listed[U](_ []U) string {
	return U.name
}

fn (h Holder[T]) made[U]() string {
	return U.name
}

struct Wide[T] {
	Holder[T]
	n int
}

fn run[T](x T) []string {
	w := Wide[T]{ Holder: Holder[T]{ value: x } }
	return [x].map(w.names[int, int](it))
}

fn main() {
	println(run(1))
}
