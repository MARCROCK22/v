fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn main() {
	list := [up]
	println(list.clone()[0]('x'))
	println(list.filter(true)[0]('y'))
	println(list.map(it)[0]('z'))
}
