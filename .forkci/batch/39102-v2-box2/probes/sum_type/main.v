@[generated]
module main

struct Leaf {
	n int
}

type generic = Leaf | string

fn pick(n int) generic {
	if n > 5 {
		return 'big'
	}
	return Leaf{n}
}

fn id[T](x T) T {
	return x
}

fn text(v generic) string {
	return match v {
		Leaf { 'leaf ${v.n}' }
		string { v }
	}
}

fn main() {
	println(text(id(pick(9))))
	println(text(id(pick(3))))
}
