import m as t

const table = {
	'k': 20
}
const x = if 'k' in t.table { table['k'] + t.table['k'] } else { 0 }
const y = table['k']

fn main() {
	println(t.x)
	println(t.found)
	println(x)
	println(y)
}
