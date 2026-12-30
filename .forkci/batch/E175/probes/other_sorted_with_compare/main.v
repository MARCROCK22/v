fn down(a &int, b &int) int {
	return *b - *a
}

__global x = [1, 3, 2].sorted_with_compare(down)

fn main() {
	println(x)
}
