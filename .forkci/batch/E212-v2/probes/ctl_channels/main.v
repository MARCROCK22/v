fn main() {
	mut list := []chan int{len: 2}
	list[0] = chan int{cap: 1}
	println(list.len)
	println([chan int{cap: 1}].len)
	println([][]chan int{len: 3}.len)
}
