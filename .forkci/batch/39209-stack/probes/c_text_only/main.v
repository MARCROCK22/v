struct User {
mut:
	id   int
	name string
}

fn main() {
	mut u := User{}
	$for field in User.fields {
		$if field.name == 'x == y' || field.name == '1 + 1' || field.name.len == 2 {
			println('two: ${field.name}')
		} $else {
			println('other: ${field.name}')
		}
	}
	println(u.id)
	println(u.name)
}
