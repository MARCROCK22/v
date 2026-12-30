type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	queue := Jobs{cap: 1}
	send := fn [queue] () {
		queue <- 5
	}
	send()
	got := <-queue
	println(got)
}
