def dfs(graph, start, goal):
    """
    DEPTH-FIRST SEARCH (DFS)

    PURPOSE:
    - Explores as deep as possible before backtracking

    HOW IT WORKS:
    - Uses a STACK (LIFO: Last In First Out)
    """

    # Stack for DFS traversal
    stack = [start]

    # Track visited nodes
    visited = set()

    while stack:

        # Remove last element (deepest node)
        node = stack.pop()

        # Check goal
        if node == goal:
            print("Goal reached:", node)
            return True

        # Process node
        if node not in visited:
            print("Visiting:", node)
            visited.add(node)

            # Add neighbors (reversed for correct order)
            for neighbor in reversed(graph[node]):
                stack.append(neighbor)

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
# Run DFS
dfs(graph, 'A', goal)