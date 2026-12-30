struct User {
mut:
	id   int
	name string
}

fn fill[T](mut u T) {
	$for field in T.fields {
		$if field.name.len == 2 {
			u.$(field.name) = 5
		} $else {
			u.$(field.name) = 'five'
		}
	}
}

fn main() {
	mut u := User{}
	fill(mut u)
	println(u.id)
	println(u.name)
}
