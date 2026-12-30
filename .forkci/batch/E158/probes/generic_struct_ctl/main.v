import units

type MyDegree = string

fn main() {
	mut h := units.Holder[MyDegree]{}
	h.add(MyDegree('a'))
	println(h.has(MyDegree('a')))
	println(h.has(MyDegree('b')))
}
