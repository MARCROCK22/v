fn call_or[T](value ?T, make fn () T) int {
	_ := value or {
		make()
		return 0
	}
	return 1
}

fn main() {
	println(call_or(none, fn () {}))
}
