fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

for i in 0 .. 1 {
	w := Version{i + 1}
	if i == 0 {
		dump(w)
	}
}
