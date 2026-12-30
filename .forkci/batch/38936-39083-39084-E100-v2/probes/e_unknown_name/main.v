struct User {
mut:
	id   int
	name string
}

fn main() {
	mut u := User{}
	$for field in User.fields {
		$if field.name.len == 2 {
			println(missing_name)
		} $else {
			println('other')
		}
	}
	println(u.id)
	println(u.name)
}
