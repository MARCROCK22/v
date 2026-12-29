module lib

pub struct Ban {
pub:
	reason string
}

pub interface Invoker {
	invoke() string
}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub fn wrap[T](proto T) Invoker {
	return Bound[T]{
		proto: proto
	}
}

pub fn lit(i Invoker) string {
	m := match i {
		Bound[Ban] { i.proto.reason }
		else { '-' }
	}
	s := if i is Bound[Ban] { i.proto.reason } else { '-' }
	return '${i is Bound[Ban]} ${m} ${s}'
}

pub fn litg[T](i Invoker, x T) string {
	m := match i {
		Bound[Ban] { i.proto.reason }
		else { '-' }
	}
	s := if i is Bound[Ban] { i.proto.reason } else { '-' }
	return '${i is Bound[Ban]} ${m} ${s}'
}

pub fn lita(i Invoker) string {
	return (i as Bound[Ban]).proto.reason
}

pub fn litag[T](i Invoker, x T) string {
	return (i as Bound[Ban]).proto.reason
}

pub fn litb[T](x T) string {
	b := Bound[Ban]{
		proto: Ban{
			reason: 'mk'
		}
	}
	i := Invoker(b)
	return '${i is Bound[Ban]} ${b.proto.reason}'
}
