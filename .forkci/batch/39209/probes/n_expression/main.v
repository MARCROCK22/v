struct User {
	id    int
	name  string
	email string
}

fn main() {
	$for field in User.fields {
		number := $if field.name[0..1] == 'i' { 1 } $else { 2 }
		other := $if field.name[0..1] in ['n'] { 3 } $else { 4 }
		println('${field.name} ${number} ${other}')
	}
}
