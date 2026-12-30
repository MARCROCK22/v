struct Scale {
	by int
}

fn (s Scale) of[U](value U) int {
	return s.by * int(value)
}


fn each[T, R](values []T, f fn (T) R) []R {
	mut out := []R{}
	for value in values {
		out << f(value)
	}
	return out
}

fn looked_up[T](s Scale, values []map[string]T) []int {
	return each(values, |m| s.of(m['k']))
}

fn main() {
	println(looked_up(Scale{5}, [{
		'k': 3
	}]))
}
