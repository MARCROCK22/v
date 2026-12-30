fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := chan int{cap: 1}
	send := fn [queue] () {
		queue <- 5
	}
	send()
	got := <-queue
	println(got)
}
