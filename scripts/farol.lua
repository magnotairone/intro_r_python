-- Farol de uso de IA nos exercícios.
-- No HTML, os selos [Sem IA]{.ia-nao}, [IA como tutora]{.ia-tutora} e
-- [IA liberada com verificação]{.ia-sim} são estilizados pelo style.css,
-- que acrescenta os emojis. No PDF, este filtro escreve o selo por extenso,
-- em negrito e na cor do farol, entre colchetes.

local cores = {
  ["ia-nao"] = "B00020",
  ["ia-tutora"] = "8A5A00",
  ["ia-sim"] = "1B6E20",
}

function Span(el)
  if not FORMAT:match("latex") then
    return nil
  end
  for classe, cor in pairs(cores) do
    if el.classes:includes(classe) then
      local saida = { pandoc.RawInline("latex", "\\textbf{\\textcolor[HTML]{" .. cor .. "}{[") }
      for _, item in ipairs(el.content) do
        table.insert(saida, item)
      end
      table.insert(saida, pandoc.RawInline("latex", "]}}"))
      return saida
    end
  end
  return nil
end
