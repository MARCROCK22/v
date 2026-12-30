fn twice(n int) int {
	return n * 2
}

fn call(println fn (int) int) int {
	return println(4)
}

fn show[T](x T) {
	println(x)
	print('${x}\n')
}

fn main() {
	show(call(twice))
	show([1, 2])
}
