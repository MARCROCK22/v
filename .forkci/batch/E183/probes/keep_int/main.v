fn main() {
	q := chan int{cap: 1}
	q <- 3
	x := <-q
	println(x)
}
