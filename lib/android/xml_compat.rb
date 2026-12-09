# frozen_string_literal: true

module Android
  # Compatibility helpers for reading attributes from REXML elements.
  #
  # rexml 3.4.5 stopped matching prefixed attributes by their local name only
  # (see rexml NEWS: "Stopped matching prefixed attributes by their local name
  # only"). As a result `element.attributes['versionCode']` no longer returns
  # the value of `android:versionCode`; callers must use the qualified name.
  #
  # AndroidManifest attributes use the `android:` namespace with a prefix that
  # is resolved per file, so reading by local name is the stable option. These
  # helpers match on the attribute's local name regardless of prefix and work
  # with both older and newer rexml releases.
  module XmlCompat
    module_function

    # Read an attribute value by local name.
    #
    # @param elem [REXML::Element, nil]
    # @param name [String] local attribute name (e.g. "versionCode")
    # @return [String, nil]
    def attribute_value(elem, name)
      return nil if elem.nil?

      attributes = elem.attributes
      direct = attributes[name]
      return direct unless direct.nil?

      attributes.each_attribute do |attr|
        next if attr.prefix == 'xmlns'

        return attr.value if attr.name == name
      end

      nil
    end

    # Return true when the element has an attribute with the given local name.
    #
    # @param elem [REXML::Element, nil]
    # @param name [String]
    # @return [Boolean]
    def attribute?(elem, name)
      !attribute_value(elem, name).nil?
    end
  end
end
