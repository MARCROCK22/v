fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	first := chan int{cap: 1}
	first <- 4
	println(<-first)
	println(Box{}.n)
}
