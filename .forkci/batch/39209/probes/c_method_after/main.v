struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name[0..1].to_upper() == 'I' {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
