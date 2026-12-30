const queue = chan int{cap: 2}
const done = chan bool{}

fn work() {
	mut sum := 0
	for _ in 0 .. 5 {
		sum += <-queue
	}
	println(sum)
	done <- true
}

fn main() {
	spawn work()
	for i in 0 .. 5 {
		queue <- i
	}
	println(<-done)
}
