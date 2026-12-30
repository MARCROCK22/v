__global x = [[1, 2].map(it * 2)]

fn main() {
	x << [7]
	x[0][0] += 1
	println(x)
	println(x[0][0] + 1)
}
