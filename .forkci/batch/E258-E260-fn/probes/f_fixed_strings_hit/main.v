const pairs = {
	'a': ['x', 'y']!
}

fn main() {
	x := pairs['a'] or { ['v', 'w']! }
	println(x)
}
