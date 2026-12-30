__global x = [[1, 2], [3]].map(it.map(it * 2))

fn main() {
	println(x)
}
