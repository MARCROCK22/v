fn twice(n int) int {
	return n * 2
}

fn call(panic fn (int) int) int {
	f := fn [panic] () int {
		return panic(4)
	}
	return f()
}

fn main() {
	x := call(twice)
	assert x == 8
}
