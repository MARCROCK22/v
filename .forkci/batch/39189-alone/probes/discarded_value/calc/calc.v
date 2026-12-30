module calc

pub const send = send_to

fn send_to(c chan int, n int) string {
	c <- n
	return 'sent ${n}'
}
