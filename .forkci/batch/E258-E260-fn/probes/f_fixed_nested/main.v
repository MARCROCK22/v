const rows = {
	'a': [[1, 2]!, [3, 4]!]!
}

fn main() {
	x := rows['z'] or { [[5, 6]!, [7, 8]!]! }
	println(x)
}
