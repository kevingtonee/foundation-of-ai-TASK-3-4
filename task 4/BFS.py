from collections import deque

def bfs(graph, start, goal):
    """
    BREADTH-FIRST SEARCH (BFS)

    PURPOSE:
    - Explores nodes level by level
    - Finds shortest path in unweighted graphs

    HOW IT WORKS:
    - Uses a QUEUE (FIFO: First In First Out)
    - Visits all neighbors before going deeper
    """

    # Queue for BFS traversal
    queue = deque([start])

    # Set to track visited nodes (avoid repetition)
    visited = set()

    # Continue until queue is empty
    while queue:

        # Remove node from front of queue
        node = queue.popleft()

        # Check if goal is reached
        if node == goal:
            print("Goal reached:", node)
            return True

        # Process node if not visited
        if node not in visited:
            print("Visiting:", node)
            visited.add(node)

            # Add all neighbors to queue
            for neighbor in graph[node]:
                queue.append(neighbor)

    return False
# Graph representation (Adjacency List)
# This graph represents connections between nodes (like cities or states in AI problems)

graph = {
    'A': ['B', 'C', 'D'],
    'B': ['E', 'F'],
    'C': [],
    'D': ['G'],
    'E': [],
    'F': [],
    'G': []
}

# Goal node in most examples
goal = 'G'

# Run BFS
bfs(graph, 'A', goal)