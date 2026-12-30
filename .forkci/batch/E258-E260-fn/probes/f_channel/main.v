fn closed() chan int {
	c := chan int{cap: 1}
	c.close()
	return c
}

const source = closed()

fn main() {
	x := <-source or { 5 }
	println(x)
}
