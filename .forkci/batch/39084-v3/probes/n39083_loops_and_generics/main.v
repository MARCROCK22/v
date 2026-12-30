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
	high = 0x10
}

fn check[T](value T) string {
	$if T is int && mask == 16 {
		return 'int'
	} $else $if mask == 16 {
		return 'other'
	}
	return 'wrong'
}

fn main() {
	println(check(1))
	println(check('x'))
	$for field in Fields.fields {
		$if field.indirections == 0x1 {
			println('${field.name} ==')
		}
		$if field.indirections < 0b1 {
			println('${field.name} <')
		}
		$if field.indirections in [0x1, 0x2] {
			println('${field.name} in')
		}
	}
	$for level in Level.values {
		$if level.value == mask {
			println('${level.name} is the mask')
		}
	}
}
