const a = chan int{cap: 1}
const b = chan string{}

fn main() {
	a <- 1
	for _ in 0 .. 2 {
		select {
			x := <-a {
				println(x)
			}
			y := <-b {
				println(y)
			}
			else {
				println('empty')
			}
		}
	}
}
