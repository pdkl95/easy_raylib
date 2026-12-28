module TermColor
  # Reset
  COLOR_RESET = "\e[0m"

  COLORS = %i[
    black
    red
    green
    yellow
    blue
    magenta
    cyan
    white
].map.with_index.to_a.to_h

  COLOR_STYLES = {
    reset:     0,
    bold:      1,
    underline: 4
  }

  COLOR_FG_MODES = {
    dim:  3,
    high: 9
  }

  COLOR_BG_MODES = {
    dim:  4,
    high: 10
  }

  def color(spec)
    fg_color = nil
    bg_color = nil
    style    = nil

    fg_mode = 3
    bg_mode = 4

    spec = if spec.is_a? Symbol
             [ spec ]
           elsif spec.is_a? String
             spec.split /[,_-]/
           elsif spec.is_a? Array
             spec.flatten
           else
             raise "cannot interpret color spec #{spec.inspect}"
           end

    spec.each do |spec_item|
      spec_item_str = spec_item.to_s
      spec_item_sym = spec_item.to_sym

      if md = /\A(fg|bg):(.+)\z/.match(spec_item)
        target, name = md.captures
        name_sym = name.to_sym

        case target
        when /fg/
          if COLORS.has_key?(name_sym)
            fg_color = COLORS[name_sym]
          elsif COLOR_FG_MODES.has_key?(name_sym)
            fg_mode = COLOR_FG_MODES[name_sym]
          else
            raise "cannpt interpret fg: spec #{name.to_s.inspect}"
          end

        when /bg/
          if COLORS.has_key?(name_sym)
            bg_color = COLORS[name_sym]
          elsif COLOR_BG_MODES.has_key?(name_sym)
            bg_mode = COLOR_BG_MODES[name_sym]
          else
            raise "cannpt interpret bg: spec #{name.to_s.inspect}"
          end

        else
          raise "unknown color target: #{target.inspect} (expected 'fg' or 'bg')"
        end

      elsif COLORS.has_key?(spec_item_sym)
        fg_color = COLORS[spec_item_sym]

      elsif COLOR_FG_MODES.has_key?(spec_item_sym)
        fg_mode = COLOR_FG_MODES[spec_item_sym]

      elsif COLOR_STYLES.has_key?(spec_item_sym)
        style = COLOR_STYLES[spec_item_sym]

      else
        raise "cannot interpret color spec item #{spec_item.inspect}"
      end
    end

    fields = []
    fields << style if style
    fields << "#{fg_mode}#{fg_color}" if fg_color
    fields << "#{bg_mode}#{bg_color}" if bg_color

    if fields.length > 0
      "\e[#{fields.join(';')}m"
    else
      ''
    end
  end

  def wrap(spec, text = nil)
    text = yield if block_given?
    if text
      "#{color(spec)}#{text}#{COLOR_RESET}"
    else
      ''
    end
  end

  extend self
end
