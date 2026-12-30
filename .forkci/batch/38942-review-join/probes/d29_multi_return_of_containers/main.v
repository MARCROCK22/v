fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn pair() ([]Version, map[string]Version) {
	return [Version{1}], {
		'a': Version{2}
	}
}

fn main() {
	dump(pair())
}
