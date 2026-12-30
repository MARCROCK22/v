struct User {
	id    int
	name  string
	email string
}

struct Pair {
	index int
	other int
}

fn show[T]() {
	$for field in T.fields {
		$if field.name[0..1] == 'i' && field.name[0..1] !in ['x'] {
			println(field.name)
		}
	}
}

fn main() {
	show[User]()
	show[Pair]()
}
