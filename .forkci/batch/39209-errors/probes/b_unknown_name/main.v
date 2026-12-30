struct User {
mut:
	id   int
	name string
}

fn main() {
	$for field in User.fields {
		$if field.name[0..1] in ['i'] {
			println(unknown_name)
		} $else {
			println(field.name)
		}
	}
}
