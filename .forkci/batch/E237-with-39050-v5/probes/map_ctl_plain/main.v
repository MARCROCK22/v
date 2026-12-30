fn same[T](x T) T {
	return x
}

fn maybe[T](x T) ?T {
	return x
}

fn up(s string) string {
	return s.to_upper()
}

fn all() map[string]fn (string) string {
	return {
		'a': up
	}
}

fn main() {
	println(unsafe { all()['a']('x') })
}
