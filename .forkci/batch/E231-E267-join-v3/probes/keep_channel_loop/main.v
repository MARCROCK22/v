fn main() {
	ch := chan int{cap: 3}
	for i in 0 .. 3 {
		ch <- i
	}
	ch.close()
	mut sum := 0
	for {
		sum += <-ch or { break }
	}
	println(sum)
}
