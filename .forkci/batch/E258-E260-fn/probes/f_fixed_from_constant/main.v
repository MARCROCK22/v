const other = [5, 6]!

const pairs = {
	'a': [1, 2]!
}

fn main() {
	x := pairs['z'] or { other }
	println(x)
}
