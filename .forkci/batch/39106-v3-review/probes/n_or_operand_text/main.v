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

fn find(s string) ?string {
	return s
}

const n = 4
const x = if yes() { find('a${n}' + 'b') or { 'q' } } else { '' }

fn main() {
	println(x)
}
