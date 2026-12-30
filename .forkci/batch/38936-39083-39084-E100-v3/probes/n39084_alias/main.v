import shape as s

const own = 5

fn main() {
	$match own {
		s.limit { println('wrong limit') }
		s.size { println('alias') }
		$else { println('wrong else') }
	}
}
