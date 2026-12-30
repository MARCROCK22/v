type Jobs = chan int

fn capacity(ch chan int) int {
	return ch.cap
}

fn main() {
	mut sum := 0
	for i in 0 .. 1000 {
		queue := Jobs{cap: i + 1}
		sum += capacity(queue)
	}
	println(sum)
}
