fn twice(n int) int {
	return n * 2
}

fn call(act fn (int) int) int {
	return act(4)
}

fn main() {
	print('${call(twice)}\n')
}
