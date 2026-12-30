struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

struct Point {
	x int
}

type Name = string
type Pos = Point
type Ints = []int
type Maybe = ?int
type Table = map[string]int
type Four = [4]int

type NameHolder = Holder[Name]
type PosHolder = Holder[Pos]
type IntsHolder = Holder[Ints]
type MaybeHolder = Holder[Maybe]
type TableHolder = Holder[Table]
type FourHolder = Holder[Four]
type ArrHolder = Holder[[]Name]
type RefHolder = Holder[&Pos]

fn main() {
	println(NameHolder{ value: 'a' }.name())
	println(NameHolder{ value: 'a' }.get())
	println(PosHolder{ value: Pos(Point{ x: 4 }) }.name())
	println(PosHolder{ value: Pos(Point{ x: 4 }) }.get().x)
	println(IntsHolder{ value: [1] }.name())
	println(IntsHolder{ value: [1] }.get().len)
	println(MaybeHolder{}.name())
	println(TableHolder{}.name())
	println(FourHolder{}.name() == Holder[Four]{}.name())
	println(ArrHolder{ value: ['n'] }.name())
	println(ArrHolder{ value: ['n'] }.get().len)
	p := Pos(Point{ x: 5 })
	println(RefHolder{ value: &p }.name())
	println(NameHolder{}.names(1))
	println(PosHolder{}.names[int](1))
	println(IntsHolder{}.names('a'))
	println(ArrHolder{}.names('a'))
}
