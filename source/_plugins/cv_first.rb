# frozen_string_literal: true

# The CV plugin sorts jobs by date, so ongoing jobs always come first.
# An entry in _data/cv.yml with `first: true` goes to the top instead.
require "al_folio_cv"

module CvFirst
  def sort(entries)
    sorted = super
    return sorted unless sorted.is_a?(Array)

    sorted.partition { |entry| entry.respond_to?(:key?) && entry["first"] }.flatten(1)
  end
end

AlFolioCv::DateSorting.singleton_class.prepend(CvFirst)
