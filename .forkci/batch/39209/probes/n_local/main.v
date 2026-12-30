struct User {
	id    int
	name  string
	email string
}

fn main() {
	first := 'i'
	$for field in User.fields {
		$if field.name[0..1] == first {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
