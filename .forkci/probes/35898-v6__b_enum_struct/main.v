import other

struct Thing {
	n int
}

fn (t Thing) str() string {
	return 'thing'
}

enum Kind {
	a
	b
}

fn main() {
	other.touch()
	t := Thing{}
	k := Kind.b
	println('${t} ${k}')
	kinds := []Kind{len: 2}
	println(kinds)
	things := []Thing{len: 2}
	println(things.len)
}
