type Value = int | string

fn main() {
	queue := chan Value{cap: 1}
	queue <- Value('v')
	x := <-queue
	println(x is string)
}
