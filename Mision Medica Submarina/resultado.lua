local composer = require("composer")

local scene = composer.newScene()

local function generarDiagnostico(conteo)

    conteo = conteo or {hipotermia=0, barotrauma=0, edc=0}

    local diagnostico = "No concluyente"
    local recomendaciones = ""

    if conteo.hipotermia > conteo.barotrauma and conteo.hipotermia > conteo.edc then
        diagnostico = "Hipotermia"
        recomendaciones =
        "• Salir del agua inmediatamente\n" ..
        "• Abrigar al paciente\n" ..
        "• Bebidas calientes\n" ..
        "• Evitar movimientos bruscos"

    elseif conteo.barotrauma > conteo.hipotermia and conteo.barotrauma > conteo.edc then
        diagnostico = "Barotrauma"
        recomendaciones =
        "• Detener ascenso\n" ..
        "• Igualar presión\n" ..
        "• Evitar bucear\n" ..
        "• Consultar especialista"

    elseif conteo.edc > conteo.hipotermia and conteo.edc > conteo.barotrauma then
        diagnostico = "EDC (El Bends)"
        recomendaciones =
        "• Administrar oxígeno\n" ..
        "• Cámara hiperbárica\n" ..
        "• Hidratación\n" ..
        "• Emergencia médica"

    else
        recomendaciones = "• Buscar atención médica inmediata"
    end

    return diagnostico, recomendaciones
end

function scene:create(event)
    local group = self.view
    local centerX = display.contentCenterX
    local width = display.contentWidth
    local height = display.contentHeight

    local conteo = composer.getVariable("conteo") or {hipotermia=0, barotrauma=0, edc=0}
    local diag, reco = generarDiagnostico(conteo)

    -- Fondo
    local bg = display.newRect(group, centerX, display.contentCenterY, width, height)
    bg:setFillColor(0.05, 0.08, 0.15)

    -- Título
    display.newText(group, "Resultado Médico", centerX, 50, native.systemFontBold, 22)

    -- Diagnóstico
    display.newText({
        parent = group,
        text = "Diagnóstico:\n" .. diag,
        x = centerX,
        y = 130,
        width = width - 40,
        font = native.systemFontBold,
        fontSize = 18,
        align = "center"
    })

    -- Recomendaciones
    display.newText({
        parent = group,
        text = "Recomendaciones:\n\n" .. reco,
        x = centerX,
        y = 260,
        width = width - 40,
        font = native.systemFont,
        fontSize = 16,
        align = "left"
    })

    -- Botón volver
    local backBtn = display.newRoundedRect(group, centerX, height - 50, 200, 40, 10)
    backBtn:setFillColor(0, 0.6, 1)

    display.newText(group, "VOLVER", centerX, backBtn.y, native.systemFontBold, 16)

    backBtn:addEventListener("tap", function()
        composer.gotoScene("menu", {effect="slideRight", time=400})
    end)
end

scene:addEventListener("create", scene)
return scene