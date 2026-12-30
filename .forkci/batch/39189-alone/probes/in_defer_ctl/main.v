import calc

fn run(c chan int) {
	defer {
		t := spawn calc.send(c, 6)
		t.wait()
	}
}

fn main() {
	c := chan int{cap: 1}
	run(c)
	println(<-c)
}
