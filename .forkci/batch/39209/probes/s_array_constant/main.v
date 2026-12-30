const names = ['a', 'b']

fn main() {
	$if names[0] in ['a'] {
		println('in')
	} $else {
		println('else')
	}
	$if names[0] == 'a' {
		println('equal')
	} $else {
		println('else')
	}
	println(names)
}
