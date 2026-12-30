fn first() int {
	return 3
}

struct Box {
	n int = first()
}

fn main() {
	numbers := chan int{cap: 1}
	numbers <- 4
	select {
		first := <-numbers {
			println(first)
		}
	}
	println(Box{}.n)
}
