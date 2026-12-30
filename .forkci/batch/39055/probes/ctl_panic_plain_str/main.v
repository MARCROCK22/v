struct Version {
	n int
}

fn (v Version) str() string {
	return 'v${v.n}'
}

fn main() {
	panic(Version{1})
}
