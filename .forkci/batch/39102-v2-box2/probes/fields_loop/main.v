@[generated]
module main

struct generic {
	n int
}

struct Holder {
	item  generic
	items []generic
	count int
}

fn make(n int) generic {
	return generic{
		n: n
	}
}

fn id[T](x T) T {
	return x
}

fn kind[T](x T) string {
	$if T is $struct {
		return 'struct'
	} $else $if T is $array {
		return 'array'
	} $else {
		return 'other'
	}
}

fn show[T](holder T) {
	$for field in T.fields {
		value := holder.$(field.name)
		same := id(value)
		direct := kind(holder.$(field.name))
		println('${field.name} ${kind(same)} ${direct}')
	}
}

fn main() {
	show(Holder{
		item:  make(1)
		items: [make(2)]
		count: 3
	})
}
