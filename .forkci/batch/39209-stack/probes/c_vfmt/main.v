struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name[0..1] == 'i' && field.name[0..1] in ['i'] && field.typ !in [f32, f64] {
			println('${field.name} then')
		} $else {
			println('${field.name} else')
		}
	}
}
