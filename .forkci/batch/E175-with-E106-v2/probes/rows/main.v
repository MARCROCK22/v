__global x = [[1, 2].map(it * 2)]
__global y = [([1, 2].map(it * 2))]

fn main() {
	x << [7]
	println(x)
	println(y)
}
