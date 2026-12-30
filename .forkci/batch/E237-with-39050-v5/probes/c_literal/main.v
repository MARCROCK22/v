fn same[T](x T) T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn main() {
	println(same([
		fn (s string) string {
			return s + '!'
		},
	])[0]('x'))
}
