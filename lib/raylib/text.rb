# frozen_string_literal: true

#################################################################
#                                                               #
# This is included to make porting existing C code easier.      #
# Instead of using these functions, use ruby's version instead. #
#                                                               #
#################################################################

module Raylib
  def TextCopy(dst, src)
    dst.replace(src)
    dst.length
  end

  def TextIsEqual(text1, text2)
    text1 == text2
  end

  def TextFormat(fmt, *param)
    fmt % param
  end

  def TextRemoveSpaces(text)
    text.gsub(/\s/, '')
  end

  def TextReplace(text, search, replacement)
    text.gsub search, replacement
  end

  alias_method :TextReplaceAlloc, :TextReplace

  def TextReplaceBetween(text, search_begin, search_end, replacement)
    sbeg = text.split(search_begin)
    send = sbeg[1].split(search_end)
    "#{sbeg[0]}#{replacement}#{send[1]}"
  end

  alias_method :TextReplaceBetweenAlloc, :TextReplaceBetween

  def TextInsert(text, insert, position)
    text.insert(position, insert)
  end

  alias_method :TextInsertAlloc, :TextInsert

  def TextJoin(textList, count, delimiter)
    textList[0, count].join(delimiter)
  end

  def TextAppend(text, append, position)
    newtext = text[0, position] + append
    text.replace(newtext)
    position.__setobj__(position.__getobj__ + append.length)
    nil
  end

  def TextFindIndex(text, search)
    text.index(search)
  end

  def TextToInteger(text)
    text.to_i(10)
  end

  def TextToFloat(text)
    text.to_f
  end
end
