struct P {
	n int
}

__global x = [P{1}, P{2}].map(it.n)

fn main() {
	println(x)
}
