const inc = add_mut

fn add_mut(mut n []int) {
	n << 1000
}

fn call(inc fn (int) int) int {
	return inc(4)
}

fn main() {
	println(call(fn (n int) int {
		return n + 1
	}))
}
