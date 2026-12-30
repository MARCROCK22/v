import time

fn show[T](value T) string {
	return 'show ${value}'
}

struct Instant {
	n int
}

fn (a Instant) < (b Instant) bool {
	return show(a.n) < show(b.n)
}

fn main() {
	mut versions := [Instant{3}, Instant{1}]
	versions.sort()
	println(versions[0].n)
	println(time.unix(3).year)
}
