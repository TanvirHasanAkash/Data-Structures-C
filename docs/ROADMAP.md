# Data Structures Roadmap

A focused four-month (~16–17 week) implementation plan covering **26 core concrete data structures** and **12 standard ADTs**—roughly two structures per week—mapped directly to this repository's directory layout.

## Four-Month Schedule

| Month | Focus | Folders | Target Deliverables |
| :--- | :--- | :--- | :--- |
| **Month 1** | Linear foundations & hashing | `linear`, `hashing` | Core contiguous/linked layouts, linear ADTs, both hash table variants, unordered ADTs |
| **Month 2** | Ordering, priority & range queries | `heaps`, `trees` | Binary heap + priority queue, BST, balanced trees + ordered ADTs, Fenwick & Segment trees |
| **Month 3** | Connections, text & caching | `graphs`, `strings`, `caches` | Graph representations, DSU, string types, Trie, LRU cache |
| **Month 4** | Systems, storage & spatial picks | `spatial`, `storage`, `probabilistic`, `concurrent` | Spatial indexes, one disk-style tree, Bloom filter, one concurrent queue |

---

## Tier 1: Core Folders

### `linear` — Month 1

**Must Do (5)**
- [ ] Dynamic Array
- [ ] Singly Linked List
- [ ] Doubly Linked List
- [ ] Circular Buffer (Ring Buffer)
- [ ] Bitset (Bit Array)

**ADTs to Expose (3)**
- [ ] Stack
- [ ] Queue
- [ ] Deque

**Optional Bonus**
- [ ] Skip List
- [ ] Sparse Set *(high value in games/ECS)*

### `hashing` — Month 1

**Must Do (2)**
- [ ] Hash Table (Separate Chaining)
- [ ] Hash Table (Open Addressing — e.g., Linear Probing or Robin Hood)

**ADTs to Expose (4)**
- [ ] Unordered Set
- [ ] Unordered Multiset
- [ ] Unordered Map
- [ ] Unordered Multimap

### `heaps` — Month 2

**Must Do (1)**
- [ ] Binary Heap (Min-Heap / Max-Heap)

**ADTs to Expose (1)**
- [ ] Priority Queue

**Optional Bonus**
- [ ] Indexed Binary Heap *(for key updates)*
- [ ] D-ary Heap *(cache locality)*

> **Skip for now:** Binomial, Fibonacci, Pairing, Skew, and Leftist heaps.

### `trees` — Month 2

**Must Do (5)**
- [ ] Binary Search Tree (BST)
- [ ] AVL Tree
- [ ] Red-Black Tree
- [ ] Fenwick Tree (Binary Indexed Tree)
- [ ] Segment Tree

**ADTs to Expose (4)**
- [ ] Ordered Set
- [ ] Ordered Multiset
- [ ] Ordered Map
- [ ] Ordered Multimap

> **Skip for now:** Splay, Treap, Scapegoat, AA, Cartesian, Link-Cut, and van Emde Boas trees.

### `graphs` — Month 3

**Must Do (3)**
- [ ] Adjacency List
- [ ] Adjacency Matrix
- [ ] Disjoint Set Union (DSU / Union-Find)

**Optional Bonus**
- [ ] Compressed Sparse Row (CSR) *(compact static graphs)*

### `strings` — Month 3

**Must Do (3)**
- [ ] Dynamic String (String Builder)
- [ ] String View (Slice)
- [ ] Trie (Prefix Tree)

**Optional Bonus**
- [ ] Radix Tree (Compressed Trie)
- [ ] Gap Buffer or Piece Table
- [ ] Suffix Array

> **Skip for now:** Suffix Tree, Suffix Automaton, Burrows-Wheeler Transform.

### `caches` — Month 3

**Must Do (1)**
- [ ] LRU Cache

**Optional Bonus**
- [ ] LFU Cache

> **Skip for now:** ARC, 2Q, TinyLFU / W-TinyLFU, SIEVE.

### `spatial` — Month 4

**Must Do (3)**
- [ ] Quadtree
- [ ] k-d Tree
- [ ] Bounding Volume Hierarchy (BVH)

**Optional Bonus**
- [ ] Octree *(3D counterpart to Quadtree)*
- [ ] Spatial Hash Grid *(practical for dynamic game objects)*

> **Skip for now:** R-Tree / R*-Tree, BSP Tree, Ball Tree, VP-Tree.

---

## Tier 2: Selective Folders (Month 4)

### `storage`

**Must Do (1)**
- [ ] B-Tree *(or jump directly to B+ Tree if only building one)*

**Optional Bonus**
- [ ] Both B-Tree and B+ Tree

> **Skip for now:** LSM-Tree / SSTable, Fractal Tree.

### `probabilistic`

**Must Do (1)**
- [ ] Bloom Filter

**Optional Bonus**
- [ ] Count-Min Sketch

> **Skip for now:** HyperLogLog, Cuckoo Filter, Quotient Filter, MinHash, t-digest.

### `concurrent`

**Must Do (1)**
- [ ] Thread-Safe Queue *(mutex-based)*

**Optional Bonus**
- [ ] Lock-Free SPSC Ring Buffer *(builds directly on `linear`)*

> **Skip for now:** Lock-Free MPMC queues, Concurrent Hash Maps, Hazard Pointers, Work-Stealing Deques.

---

## Tier 3: Deferred Past Month 4

Leave these folders empty during the initial four-month stretch. Revisit them once the core library is solid:

| Folder | Status | Suggested First Additions Later |
| :--- | :--- | :--- |
| `distributed` | Deferred | Consistent Hashing Ring, Merkle Tree |
| `persistent` | Deferred | Persistent Segment Tree, Persistent Linked List |
| `succinct` | Deferred | Bitvector with Rank/Select, Elias-Fano encoding |

---
