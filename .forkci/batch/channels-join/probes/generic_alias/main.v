type Queue[T] = chan T

fn main() {
	queue := Queue[int]{cap: 1}
	queue <- 5
	x := <-queue
	println(x)
}
