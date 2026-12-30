const pairs = {
	'a': ['x', 'y']!
}

const x = pairs['a'] or { ['v', 'w']! }

fn main() {
	println(x)
}
