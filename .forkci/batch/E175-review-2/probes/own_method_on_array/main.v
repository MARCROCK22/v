fn (a []int) count(k int) int {
	return a.len + k
}

__global x = [1, 2].count(3)

fn main() {
	println(x)
}
