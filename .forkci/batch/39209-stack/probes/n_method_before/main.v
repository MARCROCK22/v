struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name.to_upper()[0..1] == 'I' {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
