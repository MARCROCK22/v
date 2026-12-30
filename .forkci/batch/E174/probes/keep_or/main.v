fn get() ?int {
	return 5
}

const maybe = get()
const sure = get() or { 1 }

fn main() {
	println(maybe or { 0 })
	if n := maybe {
		println(n)
	}
	println(maybe == none)
	println(maybe)
	println(sure)
}
