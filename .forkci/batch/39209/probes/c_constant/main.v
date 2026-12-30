const route = 'GET /users'

fn main() {
	$if route[0..3] == 'GET' {
		println('equal')
	}
	$if route[0..3] in ['GET', 'PUT'] {
		println('in')
	}
}
