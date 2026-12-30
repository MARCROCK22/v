fn twice(n int) int {
	return n * 2
}

fn call(act fn (int) int) int {
	f := fn [act] () int {
		return act(4)
	}
	return f()
}

fn main() {
	x := call(twice)
	assert x == 8
}
