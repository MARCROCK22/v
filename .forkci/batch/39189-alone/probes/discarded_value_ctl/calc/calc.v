module calc

pub fn send(c chan int, n int) string {
	return send_to(c, n)
}

fn send_to(c chan int, n int) string {
	c <- n
	return 'sent ${n}'
}
