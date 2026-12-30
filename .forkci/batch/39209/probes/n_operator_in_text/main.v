struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name[0..1] != ' == ' && field.name[0..1] in [' in ', 'n'] {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
