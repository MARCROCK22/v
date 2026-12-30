fn main() {
	maybe := ?chan int(chan int{cap: 1})
	if q := maybe {
		q <- 2
		println(<-q)
	}
}
