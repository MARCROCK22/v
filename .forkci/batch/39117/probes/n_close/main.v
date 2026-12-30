fn main() {
	queue := chan int{cap: 1}
	queue.close()
	x := <-queue or { 7 }
	println(x)
}
