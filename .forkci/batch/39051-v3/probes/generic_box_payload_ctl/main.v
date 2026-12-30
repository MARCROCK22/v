struct Box[T] {
	x T
}

fn make[T](x T) Box[T] {
	return Box[T]{x}
}

fn start[T](x T) thread Box[T] {
	return spawn make[T](x)
}

fn wait_for[T](t thread Box[T]) T {
	return t.wait().x
}

fn start_int() thread Box[int] {
	return spawn make(5)
}

fn main() {
	a := start('a')
	println(a.wait().x)
	println(wait_for(start(3)))
	b := start_int()
	println(b.wait().x)
	mut list := []thread Box[int]{}
	list << start_int()
	println(list.wait()[0].x)
}
