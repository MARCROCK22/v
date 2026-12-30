fn get(p &int, flag bool) {
	
	value := if flag {
		println('yes')
		-1
	} else {
		100
	}
	
	println(value)
}

fn main() {
	a := 7
	get(&a, true)
	get(&a, false)
}
