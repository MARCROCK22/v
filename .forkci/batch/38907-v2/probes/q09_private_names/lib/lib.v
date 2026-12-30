module lib

const base = 10

struct Part {
	n int
}

fn (a Part) == (b Part) bool {
	return digit(a.n) == digit(b.n)
}

fn digit(n int) int {
	return n % base
}

pub struct Key {
	p Part
}

fn (a Key) == (b Key) bool {
	return a.p == b.p
}

pub fn key(n int) Key {
	return Key{Part{n}}
}
