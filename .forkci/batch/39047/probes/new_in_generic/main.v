struct Item {
mut:
	n int = 4
}

fn first[T](_ T) int {
	mut item := $new(Item)
	item.n++
	return item.n
}

fn main() {
	println(first('a'))
	println(first(1))
}
