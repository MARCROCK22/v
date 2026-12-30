__global calls int

fn seen(n int) int {
	calls++
	return n
}

fn off() bool {
	return false
}

__global x = if off() { [1, 2].map(seen(it)) } else { [7] }

fn main() {
	println(x)
	println(calls)
}
