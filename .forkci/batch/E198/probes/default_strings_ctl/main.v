struct Names {
	names [2]string = [2]string{init: 'ab'}
	id    int
}

fn main() {
	n := Names{
		id: 1
	}
	println(n.names[0])
	println(n.names[1].len)
}
