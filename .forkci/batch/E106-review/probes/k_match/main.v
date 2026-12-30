fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn twice[T](v T) T {
	return v + v
}

fn wrap[T](v T) []T {
	return [v]
}

struct Item {
	size int
}

fn (i Item) text() string {
	return '<${i.size}>'
}

enum Color {
	red
	blue
}

const x = [[1, 2].map(match it {
	1 { 'one' }
	else { 'more' }
})]

fn main() {
	println(x)
}
