type Jobs = chan int

fn main() {
	queue := Jobs{cap: 1}
	queue <- 1
	x := <-queue
	println(x)
}
