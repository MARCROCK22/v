fn main() {
	first := chan int{cap: 1}
	second := chan int{cap: 1}
	second <- 5
	select {
		a := <-first {
			println('first ${a}')
		}
		b := <-second {
			println('second ${b}')
		}
	}
}
