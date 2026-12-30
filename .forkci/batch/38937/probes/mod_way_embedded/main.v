import m

struct Mine {
	m.Box
	q int
}

fn main() {
	println(m.Emb{}.s())
	println(m.Emb{k: 1}.s())
	println(m.Emb{n: 1}.s())
	println(m.Emb2{}.s())
	println(m.Emb2{k: 2}.s())
	println(m.Emb3{}.s())
	println(m.Emb3{n: 2}.s())
	println(m.Emb3{d: 3}.s())
	println(Mine{}.s())
	println(Mine{k: 3}.s())
	println(Mine{q: 3}.s())
}
