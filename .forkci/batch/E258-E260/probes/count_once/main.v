fn load(ok bool) ?int {
	println('load')
	if ok {
		return 1
	}
	return none
}

const x = load(false) or { 7 }
const y = x + (load(true) or { 7 })

fn main() {
	println(x)
	println(y)
	println(x)
}
