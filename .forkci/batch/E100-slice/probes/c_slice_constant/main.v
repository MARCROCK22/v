const route = 'GET /users'

fn main() {
	$if route[5..10] == 'users' {
		println('then')
	} $else {
		println('else')
	}
}
