const q = chan int{cap: 1}

fn main() {
	list := [q, chan int{cap: 2}]!
	list[0] <- 1
	println(<-q)
	println(list[1].cap)
}
