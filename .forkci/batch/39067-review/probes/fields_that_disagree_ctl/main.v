struct Two[T] {
	a T
	b T
}

fn (t Two[T]) show() string {
	return '${T.name} ${t.a} ${t.b}'
}

fn make[T](x T) string {
	t := Two{
		a: x
		b: 'text'
	}
	return t.show()
}

fn main() {
	println(make(2))
}
