const version = '1.0'
const zeros = '007'

fn main() {
	$if version == '1.00' {
		println('wrong version')
	}
	$if zeros == '7' {
		println('wrong zeros')
	}
	$match zeros {
		'7' { println('wrong match') }
		'007' { println('match') }
	}
	$if version == '1.0' {
		println('version')
	}
}
