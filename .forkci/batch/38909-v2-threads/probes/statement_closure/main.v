fn run[T](x T) {
	done := chan int{cap: 4}
	one := fn [T](c chan int, x T) []T {
		c <- 1
		return [x]
	}
	two := fn [T](c chan int, x T) string {
		c <- 2
		return '${x}'
	}
	for i in 0 .. 2 {
		if i == 0 {
			spawn one(done, x)
		} else {
			spawn two(done, x)
		}
	}
	println(<-done + <-done)
}

fn main() {
	run(1)
	run('s')
}
