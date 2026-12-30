type Names = map[string]string

const names = Names({
	'a': 'one'
})

const x = names['z'] or { 'none' }

fn main() {
	println(x)
}
