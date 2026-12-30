import shape

const own = 5

$match own {
	shape.missing {
		fn init() {
			println('init of the arm')
		}
	}
}

fn main() {
	println('main')
}
