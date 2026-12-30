fn double[T](x T) T {
	return x + x
}

fn wait_for[T](t thread T) T {
	return t.wait()
}

fn main() {
	println(wait_for(spawn double[string]('a')))
}
