type Items = []int

__global x = Items([1, 2]).map(it * 2)

fn main() {
	println(x)
}
