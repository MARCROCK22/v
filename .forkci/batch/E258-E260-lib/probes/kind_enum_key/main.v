enum Kind {
	a
	b
}

const table = {
	Kind.a: 'first'
	.b: 'second'
}
const x = table[Kind.b]
const found = if yes() { table[Kind.b] } else { table[Kind.b] }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
