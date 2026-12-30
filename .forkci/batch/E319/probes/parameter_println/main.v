fn twice(n int) int {
	return n * 2
}

fn call(println fn (int) int) int {
	return println(4)
}

fn main() {
	print('${call(twice)}\n')
}
