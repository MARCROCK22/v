module main


const my_size = 5
const my_on = true
const my_minus = -5

fn main() {
	$if my_minus == -5 {
		println('0 then')
	} $else {
		println('0 else')
	}
	$if my_minus == 5 {
		println('1 then')
	} $else {
		println('1 else')
	}
	$if my_minus != -5 {
		println('2 then')
	} $else {
		println('2 else')
	}
	$if my_minus < 0 {
		println('3 then')
	} $else {
		println('3 else')
	}
	$if my_minus > -6 {
		println('4 then')
	} $else {
		println('4 else')
	}
	$if my_minus >= -5 && my_on {
		println('5 then')
	} $else {
		println('5 else')
	}
	$if -5 == my_minus {
		println('6 then')
	} $else {
		println('6 else')
	}
	$if my_size == -5 {
		println('7 then')
	} $else {
		println('7 else')
	}
	$if my_size != -5 {
		println('8 then')
	} $else {
		println('8 else')
	}
	$if my_size > -5 {
		println('9 then')
	} $else {
		println('9 else')
	}
	$if my_size == - 5 {
		println('10 then')
	} $else {
		println('10 else')
	}
	$if (my_size == -5) {
		println('11 then')
	} $else {
		println('11 else')
	}
	$if !(my_size == -5) {
		println('12 then')
	} $else {
		println('12 else')
	}
}
