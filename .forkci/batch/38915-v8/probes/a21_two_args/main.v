type Id = int
type Name = string

struct Pair[A, B] {
	a A
	b B
}

fn (p Pair[A, B]) name() string {
	return '${A.name},${B.name}'
}

fn (p Pair[A, B]) names[U](_ U) string {
	return '${A.name},${B.name},${U.name}'
}

type P1 = Pair[Id, Name]
type P2 = Pair[int, Name]
type P3 = Pair[[]Id, map[Name]Id]

fn main() {
	println(P1{}.name())
	println(P1{}.names(true))
	println(P2{}.name())
	println(P2{}.names[bool](true))
	println(P3{}.name())
	println(P3{}.names[bool](true))
}
