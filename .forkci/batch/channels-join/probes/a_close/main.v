type Jobs = chan int

fn main() {
	queue := Jobs{cap: 1}
	queue.close()
	x := <-queue or { 7 }
	println(x)
}
