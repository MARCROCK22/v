struct Box {
mut:
	value int
}

@[unsafe]
fn (b &Box) set(value int) {
	b.value = value
}

fn main() {
	box := Box{}
	unsafe { box.set(4) }
	println(box.value)
}
