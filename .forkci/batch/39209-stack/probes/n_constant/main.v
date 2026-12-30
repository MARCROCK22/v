struct User {
	id    int
	name  string
	email string
}

const first = 'i'

fn main() {
	$for field in User.fields {
		$if field.name[0..1] == first && field.name[0..1] in [first] {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
