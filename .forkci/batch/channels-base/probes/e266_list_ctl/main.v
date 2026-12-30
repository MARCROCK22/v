fn main() {
	values := ?[]int{ len: 3 }
	list := values or { panic('missing list') }
	println(list.len)
}
