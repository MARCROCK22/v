type Names = map[string]string

const names = Names({
	'a': 'one'
})

const x = names['a'] or { 'none' }

fn main() {
	println(x)
}
