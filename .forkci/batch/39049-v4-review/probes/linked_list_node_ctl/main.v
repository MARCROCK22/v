import datatypes

type Label = string

fn main() {
	mut list := datatypes.LinkedList[Label]{}
	list.push(Label('a'))
	list.push(Label('b'))
	println(string(list.last()!))
	println(list.array().map(string(it)))
	mut set := datatypes.Set[Label]{}
	set.add(Label('a'))
	set.add(Label('a'))
	println('${set.size()} ${set.exists(Label('a'))} ${set.exists(Label('b'))}')
}
