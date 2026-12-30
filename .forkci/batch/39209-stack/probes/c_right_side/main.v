struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if 'i' == field.name[0..1] {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
