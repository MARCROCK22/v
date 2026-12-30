fn set[T](x T) string {
	return '${T.name}:${x}'
}

fn run(mut n []int) {
	println(set(n))
	println(set(dump(n)))
}

mut n := [1]
run(mut n)
