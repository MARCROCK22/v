const pairs = {
	'a': ['x', 'y']!
}

const x = pairs['z'] or { ['v', 'w']! }

fn main() {
	println(x)
}
