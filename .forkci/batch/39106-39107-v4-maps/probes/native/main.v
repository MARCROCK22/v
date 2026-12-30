const table = {
	'k': 3
}
const x = table['k']
const found = 'k' in table

fn main() {
	println(x)
	println(if found { 'yes' } else { 'no' })
}
