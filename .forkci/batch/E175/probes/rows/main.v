__global x = [[1, 2].map(it * 2), [3]]

fn main() {
	x << [7]
	x[0][0] += 1
	println(x)
}
