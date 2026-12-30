const table = {
	'k': 3
}
const x = if 'k' in table { table.clone() } else { map[string]int{} }

fn main() {
	mut copy := x.clone()
	copy['k'] = 9
	println(table['k'])
	println(x['k'])
	println(copy['k'])
}
