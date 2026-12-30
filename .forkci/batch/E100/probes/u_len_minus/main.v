struct User {
mut:
	id   int
	name string
}

fn main() {
	mut u := User{}
	$for field in User.fields {
		$if 4 - field.name.len == 2 {
			u.$(field.name) = 5
		} $else {
			u.$(field.name) = 'five'
		}
	}
	println(u.id)
	println(u.name)
}
