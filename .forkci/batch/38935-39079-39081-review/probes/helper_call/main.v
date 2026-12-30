type Id = int

fn hidden(i Id) string {
	return 'h' + int(i).hex()
}

fn (i Id) str() string {
	return hidden(i)
}

fn wrap[T](x T) []T {
	return [x]
}

fn main() {
	println(wrap(Id(10)))
}
