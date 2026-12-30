struct User {
mut:
	id   int
	name string
}

fn main() {
	mut u := User{}
	$for field in User.fields {
		$if field.name.repeat(2) == 'idid' {
			println('two')
		} $else {
			println('other')
		}
	}
	println(u.id)
	println(u.name)
}
