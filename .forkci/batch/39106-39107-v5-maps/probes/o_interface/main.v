fn yes() bool {
	return true
}

fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

struct Point {
	x int
	y int
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn check(ok bool) ?int {
	if ok {
		return 5
	}
	return none
}

interface Animal {
	name() string
}

struct Dog {}

fn (d Dog) name() string {
	return 'dog'
}

fn animal(ok bool) ?Animal {
	if ok {
		return Dog{}
	}
	return none
}

const x = if yes() { animal(false) or { Animal(Dog{}) } } else { Animal(Dog{}) }

fn main() {
	println(x.name())
}
