fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut counts := {
		'a': 5
	}
	counts['a'] += half(1) or { 10 }
	counts['a'] += half(4) or { 10 }
	counts['a']
} else {
	0
}

fn main() {
	println(x)
}
