fn main() {
	a := 100
	b := 200
	c := 300
	x := '123'
	y := u64(22)
	z := 1.2
	$match $int {
		a, b {
			println('a, b')
		}
		c {
			println('c')
		}
		x {
			println('x')
		}
		y {
			println('y')
		}
		z {
			println('z')
		}
	}
	$match $string {
		a {
			println('a')
		}
		x {
			println('x')
		}
		c {
			println('c')
		}
	}
	$match $float {
		a, b {
			println('a, b')
		}
		x {
			println('x')
		}
		z {
			println('z')
		}
		$else {
			println('else')
		}
	}
	println(a + b + c)
	println(x)
	println(y)
	println(z)
}
