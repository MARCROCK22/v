fn three() int {
	return 3
}

const table = {
	'k': three
}
const x = table['k']()
const found = if yes() { table['k']() } else { table['k']() }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
