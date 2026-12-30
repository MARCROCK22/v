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

fn first(l []int) ?int {
	return l[0]
}

const x = if yes() { first([3, 1, 2].sorted()) or { 7 } } else { 0 }

fn main() {
	println(x)
}
