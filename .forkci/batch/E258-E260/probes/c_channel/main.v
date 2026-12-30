fn closed() chan int {
	c := chan int{cap: 1}
	c.close()
	return c
}

const source = closed()

const x = <-source or { 5 }

fn main() {
	println(x)
}
