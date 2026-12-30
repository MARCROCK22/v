const other = [5, 6]!

const pairs = {
	'a': [1, 2]!
}

const x = pairs['z'] or { other }

fn main() {
	println(x)
}
