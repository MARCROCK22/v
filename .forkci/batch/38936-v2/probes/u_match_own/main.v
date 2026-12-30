module main


fn helper() int {
	return 1
}

const my_size = 5
const my_on = true
const my_name = 'x'
const my_minus = -5

fn main() {
	x := 1
	$match my_size {
		6 { println(x) }
		7, 8 { println(helper()) }
		$else { println('else') }
	}
}
