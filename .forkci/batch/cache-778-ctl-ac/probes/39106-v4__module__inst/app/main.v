import m

const table = {
	'k': 20
}
const x = if 'k' in m.table { table['k'] + m.table['k'] } else { 0 }
const y = table['k']

fn main() {
	println(m.x)
	println(m.found)
	println(x)
	println(y)
}
