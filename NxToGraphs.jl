using Graphs
using PythonCall
using SparseArrays

nx = pyimport("networkx")

"""
    nx_to_simplegraph(nxG; T::Type{<:Integer}=Int)

Convert a NetworkX graph `nxG` to a Graphs.jl `SimpleGraph` or `SimpleDiGraph`.
This function uses the adjacency matrix representation for conversion.
"""
function nx_to_simplegraph_scipy(nxG; T::Type{<:Integer}=Int)
    adj_matrix = nx.to_scipy_sparse_array(nxG, format="csc")
    rows, cols = pyconvert(Tuple, adj_matrix.shape)
    data = pyconvert(Vector{Float64}, adj_matrix.data)
    row_indices = pyconvert(Vector{T}, adj_matrix.indices) .+ 1
    col_ptrs = pyconvert(Vector{T}, adj_matrix.indptr) .+ 1
    sparse_matrix = SparseMatrixCSC{Float64, T}(rows, cols, col_ptrs, row_indices, data)

    if pyconvert(Bool, nxG.is_directed())
        SimpleDiGraph(sparse_matrix .> 0)
    else
        SimpleGraph(sparse_matrix .> 0)
    end
end

"""
    nx_to_simplegraph_edges(nxG; T::Type{<:Integer}=Int)

Convert a NetworkX graph `nxG` to a Graphs.jl `SimpleGraph` or `SimpleDiGraph`.
This function uses the edge list representation for conversion.
"""
function nx_to_simplegraph_edges(nxG; T::Type{<:Integer}=Int)
    edges = nxG.edges()
    n = pyconvert(Int, nxG.number_of_nodes())
    if pyconvert(Bool, nxG.is_directed())
        graph = SimpleDiGraph(n)
    else
        graph = SimpleGraph(n)
    end
    for e in edges
        u, v = pyconvert(Tuple{T, T}, e)
        add_edge!(graph, u + 1, v + 1)  # Convert to 1-based indexing
    end
    graph
end

"""
    nx_to_simplegraph_edges(nxG; T::Type{<:Integer}=Int)

Convert a NetworkX graph `nxG` to a Graphs.jl `SimpleGraph` or `SimpleDiGraph`.
This function uses the edge list representation for conversion.
"""
function nx_to_simplegraph_edges2(nxG; T::Type{<:Integer}=Int)
    edges =pyconvert(Vector{Tuple}, nxG.edges)
    n = pyconvert(Int, nxG.number_of_nodes())
    
    el = Edge.(edges)
        
    if pyconvert(Bool, nxG.is_directed())
        graph = SimpleDiGraph(el)
    else
        graph = SimpleGraph(el)
    end
end