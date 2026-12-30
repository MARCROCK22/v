fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const a = table['k']
const b = 'k' in table
const c = if table['k'] == 1 { 'one' } else { 'other' }
const d = match table['k'] {
	1 { 'one' }
	else { 'other' }
}
const e = [table['k'], table.len]
const f = '${table['k']} ${'k' in table}'

fn main() {
	println(a)
	println(b)
	println(c)
	println(d)
	println(e)
	println(f)
}
