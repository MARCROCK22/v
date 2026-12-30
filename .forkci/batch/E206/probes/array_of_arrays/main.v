fn run[T](x T) {
	c := chan [][]T{cap: 1}
	c <- [[x], [x]]
	r := <-c
	println(r)
}

fn main() {
	run(1)
	run('s')
}
