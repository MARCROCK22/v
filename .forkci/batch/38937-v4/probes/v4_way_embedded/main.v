import m

struct Mine {
	m.Box
	q int
}

fn main() {
	size := 'mine'
	println(m.Emb{}.s())
	println(m.Emb{
		k: 1
	}.s())
	println(m.Emb2{
		n: 2
	}.s())
	println(Mine{
		k: 3
	}.s())
	println(Mine{
		q: 3
	}.s())
	println(size)
}
