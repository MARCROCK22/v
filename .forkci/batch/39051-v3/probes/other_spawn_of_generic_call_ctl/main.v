fn double[T](x T) T {
	return x + x
}

fn main() {
	t := spawn double[string]('a')
	println(t.wait())
}
