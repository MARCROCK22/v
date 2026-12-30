type Jobs = chan int

fn main() {
	first := Jobs{cap: 1}
	second := Jobs{cap: 1}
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
