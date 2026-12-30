const pairs = {
	'a': [1, 2]!
}

const x = pairs['a'] or { [3, 4]! }

fn main() {
	println(x)
}
