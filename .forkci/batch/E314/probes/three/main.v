type First = []Second

type Second = Third

type Third = [2]First

fn main() {
	x := []First{}
	println(x.len)
}
