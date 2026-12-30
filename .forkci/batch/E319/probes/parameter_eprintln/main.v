fn twice(n int) int {
	return n * 2
}

fn call(eprintln fn (int) int) int {
	return eprintln(4)
}

fn main() {
	print('${call(twice)}\n')
}
