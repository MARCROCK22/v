struct Row {
	same  [sizeof(u32)]int
	other [sizeof(u16)]int = [sizeof(u16)]int{init: 8}
	id    int
}

fn main() {
	r := Row{
		same: [sizeof(u32)]int{init: 7}
	}
	println(r.same[3])
	println(r.other[1])
	h := &Row{
		id: 1
	}
	println(h.other[0])
	println(h.same[1])
}
