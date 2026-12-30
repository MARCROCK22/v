struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name[..2] == 'na' {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
