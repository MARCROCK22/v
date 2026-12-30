type Num = int

const size = 5

fn main() {
	$if Num is string {
		println('string')
	} $else {
		println('no string')
	}
	$if Num is int && size == 5 {
		println('int')
	} $else {
		println('no int')
	}
}
