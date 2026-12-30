const table = {
	'k': 1
}

fn yes() bool {
	return true
}

const x = if yes() {
	mut n := 5
	n += table['z'] or { 7 }
	n += table['k'] or { 7 }
	n
} else {
	0
}

fn main() {
	println(x)
}
