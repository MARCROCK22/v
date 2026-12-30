fn run[T](x T) {
	c := chan [2]T{cap: 1}
	c <- [x, x]!
	r := <-c
	println(r)
}

fn main() {
	run(1)
	run('s')
}
