struct Two[T] {
	a T
	b T
}

fn (t Two[T]) show() string {
	return '${T.name} ${t.a} ${t.b}'
}

fn make[A, B](x A, y B) string {
	t := Two{
		a: x
		b: y
	}
	return t.show()
}

fn main() {
	println(make(2, 'text'))
}
