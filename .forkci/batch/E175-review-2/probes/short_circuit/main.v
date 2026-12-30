__global calls int

fn seen(n int) bool {
	calls++
	return n > 1
}

fn off() bool {
	return false
}

__global x = off() && [1, 2].any(seen(it))

fn main() {
	println(x)
	println(calls)
}
