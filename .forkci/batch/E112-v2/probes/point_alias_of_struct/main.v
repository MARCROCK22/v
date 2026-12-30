struct Holder[T] {
	value T
}

fn (h Holder[T]) pair[U](u U) string {
	return '${h.value}|${u}'
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

type Id = int
struct Point {
	n int
}

type Dot = Point
type Dots = Holder[Dot]

fn main() {
	d := Dots{Dot(Point{1})}
	f := d.names[Dot]
	println(f(Dot(Point{2})) == d.names[Dot](Dot(Point{2})))
}
