from switching_observer import classify


def test_ramsey_triangle():
    r = classify(3)
    assert r['always']==32768 and r['mixed']==r['never']==0


def test_k5_obstruction():
    r = classify(5)
    assert r['classes']==32768 and r['configurations']==2097152
    assert r['always']+r['never']+r['mixed']==r['classes']
    assert 0<r['flat_class_with_clique']<64
