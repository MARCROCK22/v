__global x = [1, 2].map(it * 2)

fn init() {
	x << 5
}

fn main() {
	println(x)
}
