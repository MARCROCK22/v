struct Plain {
	n int
}

fn (p Plain) sized(u int) string {
	return 'plain ${p.n} ${u}'
}

fn main() {
	shapes := Plain{1}
	println(shapes.sized(2))
	f := shapes.sized
	println(f(3))
	println(other())
}
