type Jobs = chan int

fn main() {
	queue := Jobs{}
	spawn fn (q Jobs) {
		q <- 4
	}(queue)
	x := <-queue
	println(x)
}
