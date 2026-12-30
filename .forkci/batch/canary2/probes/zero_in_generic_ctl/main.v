struct Item {
	n int
}

fn first(_ string) int {
	item := $zero(Item)
	return item.n
}

fn main() {
	println(first('a'))
}
