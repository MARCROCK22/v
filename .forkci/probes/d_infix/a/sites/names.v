module sites

struct Info {
pub:
	size int
	in2  Sub
}

struct Sub {
pub:
	x int
}

fn (i Info) total() int {
	return i.size + 1
}

const shape = Info{
	size: 77
	in2:  Sub{8}
}

pub struct Def {
pub:
	n int = shape.size + 1
}

@[params]
pub struct Par {
pub:
	n int = shape.size + 1
}

pub struct Emb {
	Def
}
