fn twice(n int) int {
	return n * 2
}

fn call(print fn (int) int) int {
	return print(4)
}

fn main() {
	print('${call(twice)}\n')
}
