fn main() {
	queue := &chan int{cap: 2}
	ch := *queue
	ch <- 5
	ch <- 6
	first := <-ch
	second := <-ch
	println(first)
	println(second)
}
