const queue = chan int{cap: 1}

fn main() {
	queue <- 4
	select {
		x := <-queue {
			println(x)
		}
	}
}
