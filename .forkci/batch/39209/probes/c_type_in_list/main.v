struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.typ in [int, []string] {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
