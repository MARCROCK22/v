const n = u8(200)
const sum = n + n

struct Box {
	names [sum]string
}

fn main() {
	mut names := [sum]string{}
	names[143] = 'a' + 'b'
	box := Box{
		names: names
	}
	println(box.names[143])
	println(names.len)
}
