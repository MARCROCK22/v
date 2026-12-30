fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut counts := {
		'a': 5
	}
	counts['a'] += half(1) or { 10 }
	counts['a'] += half(4) or { 10 }
	return counts['a']
}

fn main() {
	println(value())
}
