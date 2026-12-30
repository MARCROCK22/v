struct Version {
	n int
}

fn (v Version) str() string {
	return 'p${v.n}'
}

fn main() {
	dump(Version{1})
}
