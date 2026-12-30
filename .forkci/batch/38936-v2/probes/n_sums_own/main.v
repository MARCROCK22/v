module main


const five = 5
const twelve = 5 + 7

fn main() {
	$if five + 1 == 6 {
		println('sum')
	} $else {
		println('wrong')
	}
	$if twelve == 12 {
		println('twelve')
	} $else {
		println('wrong')
	}
}
