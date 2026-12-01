-- LaTeX has no tight/loose list distinction, so Pandoc makes every list from
-- \begin{itemize}/\begin{enumerate} loose (<li><p>...</p></li>). Make a list
-- tight when each item is a single paragraph, which matches how the same list
-- written in Markdown would render.
local function tighten(list)
  for _, item in ipairs(list.content) do
    if #item ~= 1 or item[1].t ~= "Para" then
      return nil
    end
  end
  for _, item in ipairs(list.content) do
    item[1] = pandoc.Plain(item[1].content)
  end
  return list
end

return { { BulletList = tighten, OrderedList = tighten } }
