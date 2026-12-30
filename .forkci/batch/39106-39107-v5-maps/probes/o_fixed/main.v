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

fn pair(ok bool) ?[2]int {
	if ok {
		return [1, 2]!
	}
	return none
}

const x = if yes() { pair(false) or { [3, 4]! } } else { [0, 0]! }

fn main() {
	println(x)
}
