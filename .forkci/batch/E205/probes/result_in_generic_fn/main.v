struct Job[T] {
	t thread !T
}

fn same[U](x U) U {
	return x
}

fn pair[U](x U) []U {
	return [x, x]
}

fn named[U](x U) map[string]U {
	return {
		'k': x
	}
}

fn maybe[U](x U) ?U {
	return x
}

fn checked[U](x U) !U {
	return x
}

fn grid[U](x U) [][]U {
	return [[x], [x, x]]
}

fn fixed[U](x U) [2]U {
	return [x, x]!
}

fn run[T](x T) {
	j := Job[T]{
		t: spawn checked(x)
	}
	a := j.t.wait() or { panic(err) }
	println(a)
}

fn main() {
	run(1)
	run('s')
}
