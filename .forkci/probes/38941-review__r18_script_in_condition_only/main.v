fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

v := Version{1}
if dump(v).n == 1 {
	println(1)
}
