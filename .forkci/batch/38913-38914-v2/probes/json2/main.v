import x.json2

struct Conf {
	a int
}

fn main() {
	mut all := [Conf{
		a: 1
	}]
	for mut c in all {
		println(json2.encode(c))
		s := json2.encode(dump(c))
		println(json2.decode[Conf](s)!.a)
	}
}
