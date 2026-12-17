from itertools import product


vectors = list(product(range(2), repeat=3))


def action(x):
    a, b, c = x
    return (a ^ b, b, c)


def fixed_space_swap(x):
    a, b, c = x
    return (c, b, a)


def pairing(x, y):
    return sum(a * b for a, b in zip(x, y)) % 2


e1 = (1, 0, 0)
e2 = (0, 1, 0)
fixed = [x for x in vectors if action(x) == x]
assert all(fixed_space_swap(x) in fixed for x in fixed)
assert fixed_space_swap(e2) == e2
assert fixed_space_swap(action(e2)) != action(fixed_space_swap(e2))
forms = [f for f in vectors if pairing(f, e1) == 0 and
         all(pairing(f, action(x)) == pairing(f, x) for x in vectors)]
permutations = set()
for f in forms:
    def transvection(x):
        return (x[0] ^ pairing(f, x), x[1], x[2])
    permutations.add(tuple(transvection(x) for x in vectors))
    assert all(action(transvection(x)) == transvection(action(x)) for x in vectors)
assert len(permutations) == len(forms) == 4
print(f"Fixed-space swap after the action on e2: {fixed_space_swap(action(e2))}.")
print(f"Action after the fixed-space swap on e2: {action(fixed_space_swap(e2))}.")
print(f"Verified {len(permutations)} distinct commuting transvections.")
