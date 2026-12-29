module sites

import a.shape

fn f(p Par) string {
	return "${p.n}"
}

pub fn run() {
	println(Def{}.n)
	println(f())
	println(Emb{}.n)
	println(shape.size)
}
