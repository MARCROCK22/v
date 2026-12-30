import calc

fn main() {
	c := chan int{cap: 1}
	spawn calc.send(c, 4)
	println(<-c)
}
