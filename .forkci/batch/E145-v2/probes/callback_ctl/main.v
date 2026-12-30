fn run[T](limit ?int, f fn () T) T {
	if _ := limit {
		println('limit')
	}
	return f()
}

fn value_or[T](value ?T, f fn () T) T {
	return value or { f() }
}

fn main() {
	println(run[int](none, fn () int {
		return 4
	}))
	println(value_or[string](none, fn () string {
		return 'b'
	}))
}
