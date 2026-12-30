import units as u

type Degree = u.Degree

fn main() {
	println(u.same(Degree(1.25), Degree(1.75)))
	println(u.same(Degree(1.25), Degree(2.75)))
}
