struct User {
	id    int
	name  string
	email string
}

struct Pair {
	index int
	other int
}

fn main() {
	$for field in User.fields {
		$for other in Pair.fields {
			$if field.name[0..1] == other.name[0..1] {
				println('${field.name} ${other.name}')
			}
		}
	}
}
