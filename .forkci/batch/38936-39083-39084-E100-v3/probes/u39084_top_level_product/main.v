import shape

const own = 5

$match own {
	shape.double {
		fn init() {
			println('init of the arm')
		}
	}
}

fn main() {
	println('main')
}
