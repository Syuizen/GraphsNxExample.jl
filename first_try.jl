using PythonCall
using BenchmarkTools
include("./NxToGraphs.jl")

nx = pyimport("networkx")

G = nx.erdos_renyi_graph(1000, 0.1)

@btime nx_to_simplegraph_scipy(G)  # 70 ms, 6.68 MiB
@btime nx_to_simplegraph_edges(G) # 40 ms, 17.70 MiB 
@btime nx_to_simplegraph_edges2(G) # 75.286 ms, 16.78 MiB