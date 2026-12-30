const pairs = {
	'a': [1, 2]!
}
__global y = pairs['z'] or { [3, 4]! }

fn main() {
	println(y)
}
