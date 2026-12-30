fn on() bool {
	return true
}

__global x = if on() { [1, 2]!.map(it * 2) } else { [0, 0]! }

fn main() {
	println(x)
}
