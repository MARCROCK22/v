fn twice(n int) int {
	return n * 2
}

fn call(eprint fn (int) int) int {
	return eprint(4)
}

fn main() {
	print('${call(twice)}\n')
}
