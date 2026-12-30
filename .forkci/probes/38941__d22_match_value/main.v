fn show[T](value T) string {
	return 'v${value}'
}

struct Version {
	n int
}

fn (v Version) str() string {
	return show(v.n)
}

fn main() {
	n := 1
	x := dump(match n {
		1 { Version{1} }
		else { Version{2} }
	})
	println(x.n)
}
