fn on() bool {
	return true
}

__global x = if on() { [1, 2].map(it * 2) } else { []int{} }

fn main() {
	println(x)
}
