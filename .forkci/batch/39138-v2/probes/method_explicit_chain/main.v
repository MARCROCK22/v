struct Box[T] {
	value T
}

fn box[T](x T) Box[T] {
	return Box[T]{
		value: x
	}
}

fn (b Box[T]) with[U](y U) Box[U] {
	return Box[U]{
		value: y
	}
}

fn (b Box[T]) text() string {
	return 'box ${b.value}'
}

fn show[T](x T) {
	println(box(x).with[T](x).text())
	println(box(x).with[int](5).with[T](x).text())
	y := box(x).with[int](6).text()
	println(y)
}

fn main() {
	show(1)
}
