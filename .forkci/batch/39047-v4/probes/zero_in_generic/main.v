struct Item {
	n int
}

fn first[T](_ T) int {
	item := $zero(Item)
	return item.n
}

fn main() {
	println(first('a'))
}
