# ChangeLog

## 2.8.0

* Fix incompatible behavior with rexml >= 3.4.5. [#18](https://github.com/icyleaf/android_parser/pull/18)
  * rexml 3.4.5 stopped matching prefixed attributes by their local name only (`element.attributes['versionCode']` no longer returns `android:versionCode`). Manifest parsing now reads attributes through `Android::XmlCompat.attribute_value`, which matches on the attribute's local name and works with both older and newer rexml. This restores `package_name`, `version_code`, `version_name`, `min_sdk_ver`, `target_sdk_version`, `label`, component names, intent-filter actions/categories/data, meta-data, queries and `use_permissions`/`use_features`.
  * Fix `NoMethodError: undefined method 'name' for REXML::Text` in `Manifest#label`. `REXML::Parent#each` now yields text nodes alongside element nodes; the lookup now guards with `is_a?(REXML::Element)` before calling `e.name`.
* Fix parsing APKs whose `AndroidManifest.xml` has no `TAG_START_NAMESPACE` block (e.g. Chromium-based APKs). [#17](https://github.com/icyleaf/android_parser/pull/17)

## 2.7.1

* Fix APK Signature Scheme v2/v3 to be compatible with rubyzip 3.x.
* Upgrade rubyzip to >= 3.4.0.

## 2.7.0

* Dropped Ruby 2.5~3.0 support, now requires Ruby 3.1+.
* Bugfix: [#7] parse library type to fix unknown chunk type 0x0203.
* Bugfix: fix 3bits of lang and country in locales.
* add fetch locales support.
* add architectures support.
* add detect universal apk.

## 2.6.0

* [#2] add queries component support.
* [#3] add detect enable kotlin code.

## 2.5.1

* Bugfix: Handle string resources referencing other resources.

## 2.5.0

> New begins!

## 0.7.0

* implement Apk#signs, Apk#certificates and Manifest#version_name (#14, #15)
* bugfix

## 0.6.0

* implement Android::Apk#layouts(#10), Android::Apk#icon(#11), Android::Apk#label(#12),
* fix bug (#13)

## 0.5.1

* [#8] add Android::Manifest#label
* [#7] fix wrong boolean value in manifest parser
* [#6] add accessor Android::Manifest#doc

## 0.5.0

* [issue #1] implement Android::Resource#find, #res_readable_id, #res_hex_id methods

## 0.4.2

* fix bugs(#2, #3)
* divide change log from readme

## 0.4.1

* fix typo
* add document

## 0.4.0

* add resource parser
* enhance dex parser

## 0.3.0

* add and change name space
* add Android::Utils module and some util methods
* add Apk#entry, Apk#each_entry, and Apk#time methods,

## 0.2.0

* update documents
* add Apk::Dex#each_strings, Apk::Dex#each_class_names

## 0.1.2

* fix bug(improve android binary xml parser)

## 0.1.1

* fix bug(failed to initialize Apk::Manifest::Meta class)
* replace iconv to String#encode(for ruby1.9)

