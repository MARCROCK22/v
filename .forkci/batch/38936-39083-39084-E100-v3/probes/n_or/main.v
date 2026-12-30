struct User {
mut:
	id   int
	name string
}

fn main() {
	mut u := User{}
	$for field in User.fields {
		$if field.name.len == 9 || field.name.ends_with('d') {
			u.$(field.name) = 5
		} $else {
			u.$(field.name) = 'five'
		}
	}
	println(u.id)
	println(u.name)
}
