struct St {
mut:
	n int
	l []string
}

fn (s &St) text() string {
	return s.n.str()
}

fn (mut s St) add() &St {
	s.n++
	return s
}

fn need(s string) string {
	return s
}

fn main() {
	shared s := St{
		n: 1
	}
	lock s {
		println(need(s.text()))
		println(need(s.add().text()))
	}
	r := rlock s {
		s.text()
	}
	println(need(r))
	println(need(rlock s {
		s.n
	}.str()))
	mut m := St{}
	println(need(m.add().add_two().text()))
}

fn (s &St) add_two() &St {
	return &St{
		n: s.n + 2
	}
}
