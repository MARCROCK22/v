__global list = [1, 2]
__global x = list.map(it * 2)

fn main() {
	println(x)
	println(list)
}
