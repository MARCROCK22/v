const pairs = {
	'a': [1.5, 2.5]!
}

const x = pairs['z'] or { [3.5, 4.5]! }

fn main() {
	println(x)
}
