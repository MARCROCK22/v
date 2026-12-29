type Id = int

struct Holder[T] {
	value T
}

fn show[T](h Holder[T]) string {
	return '${T.name}:${h.value}'
}

fn top[A](a A) string {
	return show(Holder[A]{a})
}

fn main() {
	println(top(Id(1)))
	println(top(2))
}
