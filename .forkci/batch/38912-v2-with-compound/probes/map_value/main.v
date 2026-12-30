fn main() {
	mut m := {
		'a': ?int(1)
	}
	if m['a'] != none {
		m['a'] += 5
	}
	println(m['a'] or { -1 })
}
