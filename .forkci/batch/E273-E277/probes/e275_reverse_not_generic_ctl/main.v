fn name[U](_ U) string {
	return U.name
}

fn run(xs []int) string {
	return xs.reverse().map(name(it))[0]
}

fn main() {
	println(run([1, 3]))
}
