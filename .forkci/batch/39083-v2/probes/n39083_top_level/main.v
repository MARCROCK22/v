const mask = 0x10
const limit = 1_000_000
const ratio = 1.5
const size = 5
const sum = 2 + 3
const low = -0x5
const text = '0x10'

$if mask == 16 {
	const chosen = 'then'
} $else {
	const chosen = 'else'
}

$match limit {
	1000000 {
		fn picked() string {
			return 'million'
		}
	}
	$else {
		fn picked() string {
			return 'else'
		}
	}
}

struct Buffer {
	data [bytes]u8
}

const bytes = $if mask != 16 { 3 } $else { 7 }

fn main() {
	println(chosen)
	println(picked())
	println(sizeof(Buffer))
}
