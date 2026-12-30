import other

struct Item {
	n int
}

fn (i Item) secret() int {
	return i.n
}

fn main() {
	println(Item{1}.secret())
	println(other.item().secret())
}
