const item = $zero(Item)
const base = start() + 1

struct Item {
	n int = base
}

fn start() int {
	return 6
}

fn main() {
	println(item.n)
	println(base)
}
