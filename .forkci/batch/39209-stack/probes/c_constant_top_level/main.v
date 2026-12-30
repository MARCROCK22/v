const route = 'GET /users'

$if route[0..3] == 'PUT' {
	fn init() {
		println('equal')
	}
}

fn main() {
	println('main')
}
