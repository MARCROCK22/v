fn main() {
	q := chan chan int{cap: 1}
	q <- chan int{cap: 4}
	x := <-q
	println(x.cap)
}
