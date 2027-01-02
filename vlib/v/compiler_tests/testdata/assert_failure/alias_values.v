type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

type Key = Id

type Level = u8

fn (l &Level) str() string {
	return 'level ${int(*l)}'
}

type Ids = []int

fn (i &Ids) str() string {
	return '${i.len} ids'
}

type Plain = int

fn list() []Id {
	return [Id(1)]
}

@[assert_continues]
fn check(level Level) {
	x := list()
	assert x == [Id(9)]
	assert list() == [Id(8)]
	y := Id(1)
	assert y == Id(9)
	assert y == 7
	key := Key(2)
	assert key == Key(3)
	entries := {
		'a': Id(4)
	}
	assert entries == {
		'a': Id(5)
	}
	assert level == Level(6)
	ids := Ids([1, 2])
	assert ids == Ids([1])
	plain := [Plain(1)]
	assert plain == [Plain(2)]
}

@[assert_continues]
fn check_option(o ?Id) {
	if o != none {
		assert o == Id(10)
	}
}

fn main() {
	check(Level(5))
	check_option(Id(4))
}
