# frozen_string_literal: true
# encoding: UTF-8

require 'sketchup.rb'
require 'extensions.rb'

module LSA
  module QuickDoorDrawer
    EXTENSION = SketchupExtension.new(
      'Vẽ Cửa Nhanh',
      'quick_door_drawer/main'
    )

    EXTENSION.creator = 'PhuDong - 0766771509'
    EXTENSION.description = 'Tạo cửa đi và cửa sổ tham số từ mặt phẳng đã chọn.'
    EXTENSION.version = '0.8.0'
    EXTENSION.copyright = 'Ban quyen 2026 PhuDong - 0766771509'

    Sketchup.register_extension(EXTENSION, true)
  end
end
