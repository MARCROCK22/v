fn main() {
	queue := chan string{cap: 2}
	queue <- 'a' + 'b'
	x := <-queue
	println(x)
}
