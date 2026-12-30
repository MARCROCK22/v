const pairs = {
	'a': [1, 2]!
}

fn main() {
	x := pairs['z'] or { [3, 4]! }
	println(x)
}
