"""Verify an order-five ternary orientable cycle and its optimality certificate."""

from collections import Counter
from itertools import permutations, product
from pathlib import Path


def check(condition, message):
    if not condition:
        raise ValueError(message)


def forced_omission_bound():
    alphabet = "012"
    pairs = list(permutations(alphabet, 2))
    balanced = [a * 3 + b for a, b in pairs] + ["0102", "1210", "2021"]
    even = [a + b + b + a for a, b in pairs]
    reserved = set()
    for prefix in balanced + even:
        if prefix in balanced:
            entries = [x + prefix for x in alphabet]
            check(sum(w != w[::-1] for w in entries) == 2, f"Incoming cap at {prefix}")
        else:
            check(prefix == prefix[::-1], f"Parity requires a palindrome at {prefix}")
        for digit in alphabet:
            word = prefix + digit
            key = min(word, word[::-1])
            check(word != word[::-1], f"Ineligible extension {word}")
            check(key not in reserved, f"Overlapping forced-omission groups at {word}")
            reserved.add(key)
    group_count = len(balanced) + len(even)
    check((group_count, len(reserved)) == (15, 45), "Unexpected group sizes")
    upper = (3**5 - 3**3) // 2 - group_count
    print(f"Disjoint groups: {group_count}, eligible classes in the groups: {len(reserved)}")
    return upper


def potential(word):
    """Integer endpoint weights, invariant under permutations of the alphabet."""
    a, b, c, d = word
    if a != b and a == d and b == c:  # abba
        return 2
    if a == b == c and c != d:  # aaab
        return 2
    if b == c == d and a != b:  # abbb
        return -2
    if len(set(word)) == 3:
        if a == c:  # abac
            return 1
        if b == d:  # abcb
            return -1
    return 0


def score(word):
    return potential(word[:4]) + potential(word[1:][::-1])


def certificate():
    words = ["".join(chars) for chars in product("012", repeat=5)]
    four_words = ["".join(chars) for chars in product("012", repeat=4)]
    classes = [w for w in words if w < w[::-1]]
    capped = {v for v in four_words if v == v[::-1] and v[0] != v[1]}
    check(len(classes) == 108 and len(capped) == 6, "Unexpected class counts")
    for v in four_words:
        check(potential(v) + potential(v[::-1]) == (4 if v in capped else 0),
              f"Endpoint identity failed for {v}")
    for w in classes:
        check(score(w) == score(w[::-1]), f"Score depends on orientation for {w}")
    # At each abba vertex, a cycle occurrence consumes two distinct incident
    # classes. Check the available degree, counting loops twice if any occur.
    occurrence_cap = 0
    for v in capped:
        degree = sum(int(w[:4] == v) + int(w[1:] == v) for w in classes)
        check(degree == 3, f"Unexpected degree {degree} at {v}")
        occurrence_cap += degree // 2
    counts = Counter(score(w) for w in classes)
    check(counts == {-4: 3, -2: 6, -1: 12, 0: 36, 1: 12, 2: 39},
          f"Unexpected score distribution {dict(counts)}")
    total = sum(value * count for value, count in counts.items())
    # Used scores telescope to 4 per abba occurrence. Every omitted class
    # contributes at most max_score, so at least this many must be omitted.
    max_score = max(counts)
    min_omitted = (total - 4 * occurrence_cap + max_score - 1) // max_score
    upper = len(classes) - min_omitted
    print(f"Upper certificate: {len(classes)} classes, total score {total}, "
          f"used score <= {4 * occurrence_cap}, each omission <= {max_score}")
    print(f"Omitted classes >= {min_omitted}; period <= {upper}")
    return upper


def verify_witness(upper):
    seq = Path(__file__).with_name("witness.txt").read_text(encoding="ascii").strip()
    check(len(seq) >= 5 and set(seq) <= set("012"), "Expected a ternary cyclic word")
    seen = {}
    n = len(seq)
    for start in range(n):
        for direction in (1, -1):
            w = "".join(seq[(start + direction * j) % n] for j in range(5))
            if w in seen:
                raise ValueError(f"Duplicate {w}: {seen[w]} and {(start, direction)}")
            seen[w] = (start, direction)
    print(f"Witness: period {n}, distinct position-direction readings {len(seen)}")
    check(n == upper, "Witness length does not reach the certified upper bound")
    print(f"Exact maximum period: {n}")


if __name__ == "__main__":
    upper = forced_omission_bound()
    check(certificate() == upper, "The two upper bounds disagree")
    verify_witness(upper)
