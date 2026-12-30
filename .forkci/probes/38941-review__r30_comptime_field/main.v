fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

struct Release {
	version Version
}

fn main() {
	r := Release{Version{1}}
	$for field in Release.fields {
		dump(r.$(field.name))
	}
}
