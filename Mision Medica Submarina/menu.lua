local composer = require("composer")
local widget = require("widget")

local scene = composer.newScene()

local sintomas = {
    {nombre="Temblor intenso", tipo="hipotermia"},
    {nombre="Piel fría o pálida", tipo="hipotermia"},
    {nombre="Confusión", tipo="hipotermia"},

    {nombre="Dolor de oído", tipo="barotrauma"},
    {nombre="Dificultad para equilibrar presión", tipo="barotrauma"},
    {nombre="Mareos al ascender", tipo="barotrauma"},

    {nombre="Dolor en articulaciones", tipo="edc"},
    {nombre="Fatiga extrema", tipo="edc"},
    {nombre="Dificultad para respirar", tipo="edc"}
}

function scene:create(event)
    local group = self.view
    local centerX = display.contentCenterX
    local width = display.contentWidth
    local height = display.contentHeight

    -- Fondo
    local bg = display.newRect(group, centerX, display.contentCenterY, width, height)
    bg:setFillColor(0.08, 0.12, 0.2)

    -- Título
    display.newText(group, "Asistente Médico Submarino", centerX, 40, native.systemFontBold, 20)

    -- Scroll
    local scrollView = widget.newScrollView({
        top = 80,
        width = width,
        height = height - 160
    })
    group:insert(scrollView)

    local y = 20

    for i=1,#sintomas do
        sintomas[i].seleccionado = false

        local row = display.newRoundedRect(centerX, y, width-40, 30, 10)
        row:setFillColor(0.15, 0.2, 0.3)

        local label = display.newText(sintomas[i].nombre, centerX, y, native.systemFont, 14)

        local function toggle()
            sintomas[i].seleccionado = not sintomas[i].seleccionado
            if sintomas[i].seleccionado then
                row:setFillColor(0.2, 0.8, 0.4)
            else
                row:setFillColor(0.15, 0.2, 0.3)
            end
        end

        row:addEventListener("tap", toggle)
        label:addEventListener("tap", toggle)

        scrollView:insert(row)
        scrollView:insert(label)

        y = y + 40
    end

    -- BOTÓN
    local button = display.newRoundedRect(group, centerX, height - 40, 220, 45, 12)
    button:setFillColor(0, 0.6, 1)

    display.newText(group, "DIAGNOSTICAR", centerX, button.y, native.systemFontBold, 16)

    button:addEventListener("tap", function()
        local conteo = {hipotermia=0, barotrauma=0, edc=0}
        local seleccionoAlgo = false

        for i=1,#sintomas do
            if sintomas[i].seleccionado then
                seleccionoAlgo = true
                conteo[sintomas[i].tipo] = conteo[sintomas[i].tipo] + 1
            end
        end

        if not seleccionoAlgo then
            print("Selecciona al menos un síntoma")
            return
        end

        composer.setVariable("conteo", conteo)
        composer.gotoScene("resultado", {effect="slideLeft", time=400})
    end)
end

scene:addEventListener("create", scene)
return scene