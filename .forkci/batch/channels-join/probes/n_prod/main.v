fn main() {
	queue := chan int{cap: 1}
	queue <- 1
	x := <-queue
	println(x)
}
