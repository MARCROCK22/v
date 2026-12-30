const size = 5
const own = 5

fn main() {
	$match own {
		size { println('equal') }
		$else { println('else') }
	}
}
