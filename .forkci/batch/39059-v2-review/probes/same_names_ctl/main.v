struct Holder[T] {
	item T
}

fn (h Holder[T]) count[U](list ...U) string {
	return '${T.name} ${U.name} ${list.len}'
}

struct Plain {
	Holder[int]
}

struct Shadow {
	Holder[int]
}

fn (s Shadow) count(list ...string) string {
	return 'own ${list.len}'
}

struct Base {
	n int
}

fn (b Base) count(n int) string {
	return 'base ${n}'
}

struct Over {
	Base
}

fn (o Over) count[U](list ...U) string {
	return 'over ${U.name} ${list.len}'
}

struct Deep {
	Plain
}

type Ints = Holder[int]

type Texts = Holder[string]

fn (t Texts) count(n int) string {
	return 'alias ${n}'
}

fn count[U](list ...U) string {
	return 'function ${U.name} ${list.len}'
}

fn main() {
	println(Plain{Holder[int]{1}}.count[string]('a', 'b'))
	println(Shadow{Holder[int]{1}}.count('a', 'b'))
	println(Shadow{Holder[int]{1}}.Holder.count[f64](1.5))
	println(Over{Base{1}}.count[string]('a', 'b'))
	println(Over{Base{1}}.Base.count(3))
	println(Deep{Plain{Holder[int]{1}}}.count[bool](true))
	println(Ints(Holder[int]{1}).count[string]('a'))
	println(Texts(Holder[string]{'x'}).count(4))
	println(Holder[string]{'x'}.count[int](5, 6))
	println(count(1, 2, 3))
}
