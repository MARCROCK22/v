struct Names {
	names [2]string = [2]string{init: 'a${index}'}
	id    int
}

fn main() {
	n := Names{}
	println(n.names[1])
}
