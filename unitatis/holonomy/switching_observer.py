"""Exact enumeration of binary switching orbits of K7; not a new Ramsey bound."""
from itertools import combinations
import numpy as np


def classify(k=5):
    if k not in (3,4,5,6,7):
        raise ValueError('k must be 3..7')
    edges = list(combinations(range(7),2))
    edge_index = {e:i for i,e in enumerate(edges)}
    chords = [i for i,(a,b) in enumerate(edges) if a != 0]
    representatives = np.zeros(2**15, dtype=np.uint32)
    ids = np.arange(2**15,dtype=np.uint32)
    for i,edge in enumerate(chords):
        representatives |= ((ids >> i)&1)<<edge
    switches = np.array([sum(1<<j for j,(a,b) in enumerate(edges)
                             if ((s<<1)>>a & 1) != ((s<<1)>>b & 1))
                         for s in range(64)], dtype=np.uint32)
    configs = representatives[:,None] ^ switches[None,:]
    has_clique = np.zeros(configs.shape,dtype=bool)
    for vertices in combinations(range(7),k):
        mask = np.uint32(sum(1<<edge_index[e] for e in combinations(vertices,2)))
        sub = configs & mask
        has_clique |= (sub==0)|(sub==mask)
    counts = has_clique.sum(axis=1)
    return {'k':k,'classes':len(counts),'configurations':int(configs.size),
            'always':int(np.sum(counts==64)), 'never':int(np.sum(counts==0)),
            'mixed':int(np.sum((counts>0)&(counts<64))),
            'with_monochromatic_clique':int(counts.sum()),
            'flat_class_with_clique':int(counts[0])}


if __name__ == '__main__':
    import json
    print(json.dumps([classify(k) for k in (3,4,5)],indent=2))
