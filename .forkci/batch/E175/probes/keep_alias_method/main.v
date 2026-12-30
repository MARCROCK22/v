type Items = []int

fn (i Items) count(k int) int {
	return i.len + k
}

__global x = Items([1, 2]).count(3)

fn main() {
	println(x)
}
