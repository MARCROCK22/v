fn list() []string {
	return ['a', 'b']
}

fn show[T](x T) string {
	return list().clone().last()
}

fn main() {
	println(show(1))
}
