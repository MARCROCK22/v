struct Item {
	n    int = 4
	name string
}

__global item = $zero(Item)

fn main() {
	println(item.n)
}
