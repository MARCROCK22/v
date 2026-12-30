fn twice(n int) int {
	return n * 2
}

fn call(panic fn (int) int) int {
	return panic(4)
}

fn main() {
	print('${call(twice)}\n')
}
