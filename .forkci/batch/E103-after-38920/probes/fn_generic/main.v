import m

fn show[T](first T) string {
	return '${m.draw()} ${first}'
}

fn main() {
	println(show(99))
	println(show('x'))
}
