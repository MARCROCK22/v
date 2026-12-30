fn main() {
	a := 100
	b := 200
	$match $int {
		a, b {
			println('a, b')
		}
		$else {
			println('else')
		}
	}
	$match $string {
		a {
			println('a')
		}
		b {
			println('b')
		}
		$else {
			println('else')
		}
	}
	println(a + b)
}
