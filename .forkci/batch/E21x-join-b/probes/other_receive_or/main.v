fn main() {
	ch := chan int{cap: 1}
	ch <- 7
	mut n := 0
	n = <-ch or { 0 }
	println('next')
	println(n)
}
