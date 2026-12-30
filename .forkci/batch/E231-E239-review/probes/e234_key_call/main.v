struct Counter {
mut:
	calls int
}

fn (mut c Counter) key() string {
	c.calls++
	return 'a'
}

fn main() {
	items := {
		'a': [1, 2]!
	}
	mut c := Counter{}
	for n in items[c.key()] {
		println(n)
	}
	println(c.calls)
}
