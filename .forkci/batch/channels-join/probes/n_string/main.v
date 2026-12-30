fn main() {
	queue := chan string{cap: 1}
	queue <- 'text'
	x := <-queue
	println(x)
}
