fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn (a Version) == (b Version) bool {
	return '${a}' == '${b}'
}

fn main() {
	println(Version{1} in [Version{1}])
}
