fn run[T](x T) {
	c := chan []T{}
	spawn fn [c, x] [T]() {
		c <- [x]
	}()
	r := <-c
	println(r)
}

fn main() {
	run(1)
	run('s')
}
