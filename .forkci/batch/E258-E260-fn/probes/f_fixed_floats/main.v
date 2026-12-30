const pairs = {
	'a': [1.5, 2.5]!
}

fn main() {
	x := pairs['z'] or { [3.5, 4.5]! }
	println(x)
}
