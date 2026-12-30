const maybe = ?chan int(chan int{cap: 1})

fn main() {
	if q := maybe {
		q <- 2
		println(<-q)
	}
}
