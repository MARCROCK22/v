__global x = ([1, 2].map(it * 2))
__global y = [[1, 2].map(it * 2)]

fn main() {
	println(x)
	println(y)
	y << [7]
	println(y)
}
