import time

fn show[T](value T) string {
	return 'show ${value}'
}

struct Instant {
	n int
}

fn (a Instant) == (b Instant) bool {
	return show(a.n) == show(b.n)
}

fn main() {
	versions := [Instant{3}, Instant{1}]
	println(Instant{1} in versions)
	println(time.unix(3).year)
}
