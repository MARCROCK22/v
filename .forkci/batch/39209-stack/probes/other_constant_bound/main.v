struct User {
	id    int
	name  string
	email string
}

const count = 1

fn main() {
	$for field in User.fields {
		$if field.name[0..count] == 'i' {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
