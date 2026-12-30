struct User {
	id    int
	name  string
	email string
}

fn show[T]() {
	$if T.name[0..1] == 'U' {
		println('then')
	} $else {
		println('else')
	}
}

fn main() {
	show[User]()
	show[int]()
}
