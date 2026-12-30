type Jobs = chan string

fn main() {
	queue := Jobs{cap: 1}
	queue <- 'text'
	x := <-queue
	println(x)
}
