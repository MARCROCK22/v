fn same[T](x T) T {
	return x
}

fn main() {
	ch := chan int{cap: 1}
	ch <- 4
	println(<-same(ch) or { 5 })
}
