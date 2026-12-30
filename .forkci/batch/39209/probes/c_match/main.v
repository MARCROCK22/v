struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		$match field.name {
			'id' { println('one') }
			$else { println('other') }
		}
	}
}
