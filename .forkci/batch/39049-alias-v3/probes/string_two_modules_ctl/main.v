import mid

type MyDegree = string

fn main() {
	println(mid.same(MyDegree('a'), MyDegree('a')))
	println(mid.same(MyDegree('a'), MyDegree('b')))
}
