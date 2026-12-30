import left as l
import right as r

type Any = r.Id | l.Id

fn show(a Any) string {
	return match a {
		l.Id { 'left ${int(a)}' }
		r.Id { 'right ${int(a)}' }
	}
}

fn main() {
	println(show(l.Id(4)))
	println(show(r.Id(5)))
}
