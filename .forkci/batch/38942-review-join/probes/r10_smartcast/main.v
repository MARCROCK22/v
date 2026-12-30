fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

type Any = Version | int

fn describe(x Any) {
	if x is Version {
		dump(x)
	}
	match x {
		Version { dump(x) }
		int { println(x) }
	}
}

fn main() {
	describe(Any(Version{1}))
}
