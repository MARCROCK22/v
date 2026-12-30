const pairs = {
	'a': [1, 2]!
}

fn main() {
	x := pairs['a'] or { [3, 4]! }
	println(x)
}
