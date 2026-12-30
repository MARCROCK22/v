type Jobs = chan Value

type Value = int | string

fn main() {
	queue := Jobs{cap: 1}
	queue <- Value('v')
	x := <-queue
	println(x is string)
}
