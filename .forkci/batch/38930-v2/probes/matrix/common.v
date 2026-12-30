module main

struct Item {
	name string
	tags []string
}

struct Deep {
	item Item
	id   int
}

type Text = string

type Value = Item | int | string

fn mk(round int) string {
	return 'm${round}'
}

fn mk_list(round int) []string {
	return ['l${round}', 'k${round}']
}

fn call(f fn () int) int {
	return f()
}

fn take(s string) int {
	return s.len
}

fn check(ok bool, code int) {
	if !ok {
		eprintln('BADVALUE')
		exit(3)
	}
}

const greeting = 'g'.repeat(3)
