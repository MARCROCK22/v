fn pair(x int) []int {
	return [x, x]
}

fn main() {
	t := spawn pair(1)
	println(t)
	r := t.wait()
	println(r.len)
}
