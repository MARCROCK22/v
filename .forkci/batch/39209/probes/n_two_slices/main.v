struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name[0..2][1..2] == 'd' {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
