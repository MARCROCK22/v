fn main() {
	queue := chan string{cap: 1}
	queue <- 'a'
	println(<-queue)
}
