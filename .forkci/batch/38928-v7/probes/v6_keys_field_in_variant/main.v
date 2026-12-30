import m

fn main() {
	s := m.Top{}.shape
	if s is m.Item {
		println(s.cells[1].len)
	} else {
		println("no variant")
	}
}
