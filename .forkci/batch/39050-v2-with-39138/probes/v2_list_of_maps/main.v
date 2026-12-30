fn wrap[T](x T) []T {
	return [x, x]
}

fn main() {
	ages := {
		'a': 1
	}
	println('${wrap(ages)[..1]}')
}
