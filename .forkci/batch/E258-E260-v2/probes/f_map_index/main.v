const table = {
	'k': 1
}

fn value() int {
	mut n := 5
	n += table['z'] or { 7 }
	n += table['k'] or { 7 }
	return n
}

fn main() {
	println(value())
}
