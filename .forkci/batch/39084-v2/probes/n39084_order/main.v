import shape

const own = 5
const minus = -3
const yes = true
const word = 'x'
const half = 1.50

fn main() {
	$match own {
		shape.limit { println('wrong limit') }
		shape.size { println('second') }
		5 { println('wrong 5') }
		$else { println('wrong else') }
	}
	$match own {
		shape.limit, 4, shape.size { println('one of three') }
		own { println('wrong own') }
	}
	$match own {
		shape.limit { println('wrong limit') }
		own { println('known after waiting') }
		shape.size { println('wrong size') }
		$else { println('wrong else') }
	}
	$match own {
		own { println('known first') }
		shape.size { println('wrong size') }
	}
	$match own {
		shape.size { println('waiting first') }
		own { println('wrong own') }
	}
	$match own {
		shape.limit { println('wrong limit') }
		shape.low { println('wrong low') }
		$else { println('else') }
	}
	$match own {
		shape.limit { println('wrong limit') }
		shape.low { println('wrong low') }
	}
	println('end')
}
