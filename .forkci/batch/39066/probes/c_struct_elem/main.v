struct Item {
	size int
}

const queue = chan Item{cap: 1}

fn main() {
	queue <- Item{3}
	println((<-queue).size)
}
