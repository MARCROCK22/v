fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn show[T](first T) {
	println('${first} ${Box{}.n}')
}

fn main() {
	show(99)
	show('text')
}
