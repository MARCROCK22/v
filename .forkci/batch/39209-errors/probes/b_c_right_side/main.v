struct User {
mut:
	id   int
	name string
}

fn main() {
	mut user := User{}
	$for field in User.fields {
		$if 'i' == field.name[0..1] {
			user.$(field.name) = 5
		} $else {
			user.$(field.name) = 'five'
		}
	}
	println(user)
}
