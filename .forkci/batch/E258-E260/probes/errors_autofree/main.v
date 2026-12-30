struct Missing {
	Error
	name string
}

fn (m Missing) msg() string {
	return 'missing ' + m.name
}

fn find(name string) !string {
	return Missing{
		name: name.to_upper()
	}
}

const from_type = find('a') or { err.msg() }
const from_text = find('b') or { 'x ' + err.msg() }
const plain = find('c') or { 'none' }
const from_literal = fn (name string) string {
	return find(name) or { err.msg() }
}

fn main() {
	println(from_type)
	println(from_text)
	println(plain)
	println(from_literal('d'))
	println(from_literal('e'))
}
