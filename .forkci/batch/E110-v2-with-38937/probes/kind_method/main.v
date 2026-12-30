fn first() int {
	return 3
}

struct Box {
	n int = first()
}

struct Item {
	n int
}

fn (first Item) show() {
	println('${first.n} ${Box{}.n}')
}

fn main() {
	Item{8}.show()
}
