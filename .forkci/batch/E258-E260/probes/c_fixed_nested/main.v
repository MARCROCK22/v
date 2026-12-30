const rows = {
	'a': [[1, 2]!, [3, 4]!]!
}

const x = rows['z'] or { [[5, 6]!, [7, 8]!]! }

fn main() {
	println(x)
}
