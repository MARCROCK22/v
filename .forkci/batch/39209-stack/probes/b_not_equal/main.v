struct User {
mut:
	id   int
	name string
}

fn main() {
	mut user := User{}
	$for field in User.fields {
		$if field.name[0..1] != 'n' {
			user.$(field.name) = 5
		} $else {
			user.$(field.name) = 'five'
		}
	}
	println(user)
}
