const factor = 3

__global x = [[1, 2].map(it * factor)]

fn main() {
	println(x)
}
