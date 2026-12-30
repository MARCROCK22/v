module calc

pub fn send(c chan int, n int) {
	send_to(c, n)
}

fn send_to(c chan int, n int) {
	c <- n
}
