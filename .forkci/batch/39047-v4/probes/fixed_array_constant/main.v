struct Item {
	n int = 4
}

const items = [$zero(Item), $zero(Item)]!

fn main() {
	println(items[0].n + items[1].n)
}
