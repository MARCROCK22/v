const table = {
	'a': 1
}

fn main() {
	x := table['z'] or { 7 }
	println(x)
}
