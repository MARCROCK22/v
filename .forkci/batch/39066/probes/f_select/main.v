fn main() {
	queue := chan int{cap: 1}
	queue <- 4
	select {
		x := <-queue {
			println(x)
		}
	}
}
