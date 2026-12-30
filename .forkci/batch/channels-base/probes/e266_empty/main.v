fn main() {
	queue := ?chan int{}
	println(queue == none)
	other := ?chan int{cap: 0}
	println(other == none)
}
