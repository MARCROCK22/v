fn main() {
	p := &[sizeof(u32)]int{init: 7}
	println((*p)[2])
}
