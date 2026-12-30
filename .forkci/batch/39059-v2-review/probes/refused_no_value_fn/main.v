fn nothing() {}

fn many[T](list ...T) int {
	return list.len
}

fn main() {
	println(many(nothing()))
}
