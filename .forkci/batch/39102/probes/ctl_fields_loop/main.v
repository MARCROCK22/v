module main

struct Inner {
	n int
}

struct Holder[T] {
	item  T
	items []T
	name  string
}

fn size[T](x T) int {
	$if T is $array {
		return x.len
	} $else $if T is string {
		return x.len
	} $else {
		return -1
	}
}

fn sizes[T](holder T) []int {
	mut out := []int{}
	$for field in T.fields {
		value := holder.$(field.name)
		out << size(value)
	}
	return out
}

fn main() {
	println(sizes(Holder[Inner]{
		items: [Inner{1}, Inner{2}]
		name:  'abc'
	}))
	println(sizes(Holder[string]{
		item: 'four'
	}))
}
