struct Job[T] {
	t thread map[string]T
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

fn (j Job[T]) done() string {
	r := j.t.wait()
	return 'done ${r}'
}

fn main() {
	j := Job[int]{
		t: spawn named(1)
	}
	println(j.done())
	k := Job[string]{
		t: spawn named('s')
	}
	println(k.done())
}
