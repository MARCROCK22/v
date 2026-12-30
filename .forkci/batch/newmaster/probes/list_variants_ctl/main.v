import lib

struct Mute {
	n int
}

type Act = []lib.Ban | []Mute

fn text(a Act) string {
	return match a {
		[]lib.Ban { 'list of lib.Ban, ${a.len}' }
		[]Mute { 'list of Mute, ${a.len}' }
	}
}

fn main() {
	x := Act([lib.Ban{'ann'}])
	y := Act([Mute{1}, Mute{2}])
	println(x is []lib.Ban)
	println(y is []lib.Ban)
	println(x is []Mute)
	println(y is []Mute)
	println(text(x))
	println(text(y))
}
