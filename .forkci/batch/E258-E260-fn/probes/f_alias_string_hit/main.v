type Names = map[string]string

const names = Names({
	'a': 'one'
})

fn main() {
	x := names['a'] or { 'none' }
	println(x)
}
