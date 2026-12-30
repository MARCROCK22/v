struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$if field.name[0..1] == 'i' {
			println('first')
		} $else $if field.name[0..1] in ['n'] {
			println('second')
		} $else {
			println('third')
		}
	}
}
