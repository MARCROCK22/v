import calc

fn main() {
	c := chan int{cap: 1}
	go calc.send(c, 4)
	println(<-c)
}
