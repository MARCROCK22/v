struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name.starts_with('i') {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
