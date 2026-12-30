type Names = map[string]string

const names = Names({
	'a': 'one'
})

fn main() {
	x := names['z'] or { 'none' }
	println(x)
}
