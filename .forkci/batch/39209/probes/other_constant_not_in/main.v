const route = 'GET /users'

fn main() {
	$if route[0..3] !in ['PUT'] {
		println('then')
	} $else {
		println('else')
	}
}
