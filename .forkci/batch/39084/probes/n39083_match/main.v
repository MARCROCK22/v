const mask = 0x10
const limit = 1_000_000
const ratio = 1.5
const size = 5
const sum = 2 + 3
const low = -0x5
const text = '0x10'

fn main() {
	$match mask {
		17, 10 { println('wrong 17') }
		16 { println('hex') }
		$else { println('wrong else') }
	}
	$match 1.50 {
		ratio { println('float') }
		$else { println('wrong else') }
	}
	name := $match limit {
		1000000 { 'million' }
		$else { 'wrong else' }
	}
	println(name)
	$match text {
		'16' { println('wrong text') }
		$else { println('text') }
	}
}
