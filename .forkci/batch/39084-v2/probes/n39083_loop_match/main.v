const mask = 0x10
const limit = 1_000_000
const ratio = 1.5
const size = 5
const sum = 2 + 3
const low = -0x5
const text = '0x10'

struct Fields {
	plain  int
	nested &int = unsafe { nil }
}

enum Level {
	low  = 1
	high = 16
}

fn main() {
	$for field in Fields.fields {
		$match field.indirections {
			0x1 { println('${field.name} is a reference') }
			0b0 { println('${field.name} is a value') }
			$else { println('wrong else') }
		}
	}
	$for level in Level.values {
		$match level.value {
			0x10 { println('${level.name} is 16') }
			$else { println('${level.name} else') }
		}
	}
	local := 0x20
	$match local {
		32 { println('local') }
		$else { println('wrong local') }
	}
	half := 1.5
	$match half {
		1.50 { println('half') }
		$else { println('wrong half') }
	}
}
