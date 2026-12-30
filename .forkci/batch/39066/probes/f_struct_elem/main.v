struct Item {
	size int
}

fn main() {
	queue := chan Item{cap: 1}
	queue <- Item{3}
	println((<-queue).size)
}
