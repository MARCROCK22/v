const pairs = {
	'a': ['x', 'y']!
}

fn main() {
	x := pairs['z'] or { ['v', 'w']! }
	println(x)
}
