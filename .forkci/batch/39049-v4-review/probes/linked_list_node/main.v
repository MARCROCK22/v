import datatypes

type ListNode = string

fn main() {
	mut list := datatypes.LinkedList[ListNode]{}
	list.push(ListNode('a'))
	list.push(ListNode('b'))
	println(string(list.last()!))
	println(list.array().map(string(it)))
	mut set := datatypes.Set[ListNode]{}
	set.add(ListNode('a'))
	set.add(ListNode('a'))
	println('${set.size()} ${set.exists(ListNode('a'))} ${set.exists(ListNode('b'))}')
}
