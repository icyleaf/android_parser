# frozen_string_literal: true

require 'spec_helper'

describe Android::XmlCompat do
  # rexml >= 3.4.5 stopped matching prefixed attributes by local name
  # (rexml NEWS: "Stopped matching prefixed attributes by their local name
  # only"). AndroidManifest attributes are namespaced with a per-file prefix,
  # so these helpers must keep working on both old and new rexml.
  let(:xml) do
    <<~XML
      <manifest xmlns:android="http://schemas.android.com/apk/res/android"
                package="com.example"
                android:versionCode="42"
                android:versionName="1.2.3">
        <application android:label="Sample">
          <activity android:name="com.example.Main" />
        </application>
      </manifest>
    XML
  end
  let(:doc) { REXML::Document.new(xml) }
  let(:root) { doc.root }

  describe '.attribute_value' do
    it 'reads a non-namespaced attribute' do
      expect(described_class.attribute_value(root, 'package')).to eq('com.example')
    end

    it 'reads a namespaced attribute by local name' do
      expect(described_class.attribute_value(root, 'versionCode')).to eq('42')
      expect(described_class.attribute_value(root, 'versionName')).to eq('1.2.3')
    end

    it 'reads a namespaced attribute from a nested element' do
      app = doc.elements['/manifest/application']
      expect(described_class.attribute_value(app, 'label')).to eq('Sample')
    end

    it 'returns nil for a missing attribute' do
      expect(described_class.attribute_value(root, 'missing')).to be_nil
    end

    it 'returns nil for a nil element' do
      expect(described_class.attribute_value(nil, 'package')).to be_nil
    end

    it 'does not match the namespace declaration attribute' do
      expect(described_class.attribute_value(root, 'android')).to be_nil
    end
  end

  describe '.attribute?' do
    it 'is true when present' do
      expect(described_class.attribute?(root, 'versionCode')).to be true
    end

    it 'is false when absent' do
      expect(described_class.attribute?(root, 'missing')).to be false
    end
  end
end
