export edge_fringe_entrance!, edge_fringe_exit!
function edge_fringe_entrance!(x, px, y, py, ct, δ, inv_rho, edge_angle, fint, gap, method)
    # AT function. Ref[Terebilo, Andrei. "Accelerator modeling with MATLAB accelerator toolbox." PACS2001 (2001)].
    #      method 0 no fringe field
    #      method 1 legacy version Brown First Order
    #      method 2 SOLEIL close to second order of Brown
    #      method 3 THOMX

    # Edge Fringe Field for Entrance
    if fint == 0.0 || gap == 0.0 || method == 0
        fringecorr = 0.0
    else
        sedge = sin(edge_angle)
        cedge = cos(edge_angle)
        fringecorr = inv_rho * gap * fint * (1.0 + sedge^2) / cedge
    end

    fx = inv_rho * tan(edge_angle)
    if method == 1
        fy = inv_rho * tan(edge_angle - fringecorr / (1.0 + δ))
    elseif method == 2
        fy = inv_rho * tan(edge_angle - fringecorr / (1.0 + δ)) / (1.0 + δ)
    elseif method == 3
        fy = inv_rho * tan(edge_angle - fringecorr + px / (1.0 + δ))
    else  # Fallback to legacy version
        fy = inv_rho * tan(edge_angle - fringecorr / (1.0 + δ))
    end

    px += x * fx
    py -= y * fy
    return x, px, y, py, ct, δ
end

function edge_fringe_exit!(x, px, y, py, ct, δ, inv_rho, edge_angle, fint, gap, method)
    # AT function. Ref[Terebilo, Andrei. "Accelerator modeling with MATLAB accelerator toolbox." PACS2001 (2001)].
    #      method 0 no fringe field
    #      method 1 legacy version Brown First Order
    #      method 2 SOLEIL close to second order of Brown
    #      method 3 THOMX
    
    # Edge Fringe Field for Exit
    if fint == 0.0 || gap == 0.0 || method == 0
        fringecorr = 0.0
    else
        sedge = sin(edge_angle)
        cedge = cos(edge_angle)
        fringecorr = inv_rho * gap * fint * (1.0 + sedge^2) / cedge
    end

    fx = inv_rho * tan(edge_angle)
    if method == 1
        fy = inv_rho * tan(edge_angle - fringecorr / (1.0 + δ))
    elseif method == 2
        fy = inv_rho * tan(edge_angle - fringecorr / (1.0 + δ)) / (1.0 + δ)
    elseif method == 3
        fy = inv_rho * tan(edge_angle - fringecorr - px / (1.0 + δ))
    else  # Fallback to legacy version
        fy = inv_rho * tan(edge_angle - fringecorr / (1.0 + δ))
    end

    px += x * fx
    py -= y * fy
    return x, px, y, py, ct, δ
end


# use for other methods, still to implement 
@inline function edge_fringe_entrance_device(x, px, y, py, δ,
                                            irho, edge_angle,
                                            fint, gap, method)

    if fint == 0.0 || gap == 0.0 || method == 0
        fringecorr = 0.0
    else
        sedge = sin(edge_angle)
        cedge = cos(edge_angle)
        fringecorr = irho * gap * fint * (1 + sedge^2) / cedge
    end

    fx = irho * tan(edge_angle)

    if method == 1
        fy = irho * tan(edge_angle - fringecorr/(1+δ))
    elseif method == 2
        fy = irho * tan(edge_angle - fringecorr/(1+δ)) / (1+δ)
    elseif method == 3
        fy = irho * tan(edge_angle - fringecorr + px/(1+δ))
    else
        fy = irho * tan(edge_angle - fringecorr/(1+δ))
    end

    px += x * fx
    py -= y * fy

    return x, px, y, py
end