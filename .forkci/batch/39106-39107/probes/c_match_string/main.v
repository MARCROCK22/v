const name = 'c'

const x = match name {
	'a' { 1 }
	'b', 'c' { 2 }
	else { 3 }
}

fn main() {
	println(x)
}
