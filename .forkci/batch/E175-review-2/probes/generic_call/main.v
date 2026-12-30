fn same[T](a T) T {
	return a
}

__global x = same([1, 2].map(it * 2))

fn main() {
	println(x)
}
