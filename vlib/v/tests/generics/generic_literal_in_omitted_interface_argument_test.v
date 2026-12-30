// https://github.com/vlang/v/issues/39055
// The only generic code of this program is in an argument that a call through an interface omits.
// Its default is a generic literal and not a call: a file without `fn main` counts every function
// that a field default names.
struct Box[T] {
	value T
}

@[params]
struct Options {
	size int = Box{
		value: 5
	}.value
}

interface Runner {
	run(o Options) int
}

struct Task {}

fn (t Task) run(o Options) int {
	return o.size
}

fn test_omitted_argument_of_an_interface_method() {
	runner := Runner(Task{})
	assert runner.run() == 5
}
