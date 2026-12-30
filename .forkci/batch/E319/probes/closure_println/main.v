fn twice(n int) int {
	return n * 2
}

fn call(println fn (int) int) int {
	f := fn [println] () int {
		return println(4)
	}
	return f()
}

fn main() {
	x := call(twice)
	assert x == 8
}
