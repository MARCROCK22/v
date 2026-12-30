import mid

type Degree = string

fn main() {
	println(mid.same(Degree('a'), Degree('a')))
	println(mid.same(Degree('a'), Degree('b')))
}
