const table = &{
	'k': 3
}
const x = unsafe { (*table)['k'] }
const found = if yes() { unsafe { (*table)['k'] } } else { unsafe { (*table)['k'] } }

fn yes() bool {
	return true
}

fn main() {
	println(x)
	println(found)
}
