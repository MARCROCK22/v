type Jobs = chan string

fn main() {
	queue := Jobs{cap: 2}
	queue <- 'a' + 'b'
	x := <-queue
	println(x)
}
