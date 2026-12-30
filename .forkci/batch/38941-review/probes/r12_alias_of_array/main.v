fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return 'n'
}

type Versions = []Version

fn (v Versions) str() string {
	return show(v.len)
}

fn main() {
	v := Versions([Version{1}])
	dump(v)
}
