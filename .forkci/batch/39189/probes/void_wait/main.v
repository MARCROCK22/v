import calc

fn main() {
	c := chan int{cap: 1}
	t := spawn calc.send(c, 4)
	t.wait()
	println(<-c)
}
