# frozen_string_literal: true

require "test_helper"

class RecordingStudioMetricsTest < Minitest::Test
  def test_version_matches_release
    assert_equal "0.12.0", ::RecordingStudioMetrics::VERSION
  end

  def test_engine_exists
    assert_kind_of Class, ::RecordingStudioMetrics::Engine
  end

  def test_admin_adapter_autoloads_without_admin_constant
    lib = File.read(File.expand_path("../lib/recording_studio_metrics.rb", __dir__))

    assert_includes lib, 'autoload :Admin, "recording_studio_metrics/admin"'
    refute_includes lib, 'require "recording_studio_metrics/admin"'
  end

  def test_gemspec_requires_recording_studio_7
    gemspec = File.read(File.expand_path("../recording_studio_metrics.gemspec", __dir__))

    assert_includes gemspec, 'spec.add_dependency "recording_studio", ">= 7.0", "< 8.0"'
    refute_includes gemspec, '"~> 4.2"'
    refute_includes gemspec, '"< 5"'
  end

  def test_gemspec_excludes_cursor_config
    spec = Gem::Specification.load(File.expand_path("../recording_studio_metrics.gemspec", __dir__))
    cursor_files = spec.files.select { |path| path == ".cursor" || path.split("/").include?(".cursor") }

    assert_empty cursor_files, "gemspec must not package .cursor/ (got #{cursor_files.inspect})"
  end

  def test_cursor_environment_is_repo_managed_without_snapshot
    path = File.expand_path("../.cursor/environment.json", __dir__)
    json = JSON.parse(File.read(path))

    assert_equal "recording-studio-gem-template", json["name"]
    assert_equal ".cursor/install.sh", json["install"]
    assert_equal ".cursor/start.sh", json["start"]
    refute json.key?("snapshot"), "snapshot pins a Personal build and skips install"
    refute json.key?("agentCanUpdateSnapshot")
  end

  def test_cursor_install_still_fetches_skills
    install_script = File.read(File.expand_path("../.cursor/install.sh", __dir__))

    assert_includes install_script, "fetch-skills.sh"
  end

  def test_dummy_gemfile_pins_recording_studio_6_1
    gemfile = File.read(File.expand_path("dummy/Gemfile", __dir__))

    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio", tag: "v7.17.0"'
    assert_includes gemfile, 'gem "recording_studio", "~> 7.17"'
    refute_includes gemfile, 'tag: "v7.8.0"'
    refute_includes gemfile, 'tag: "v7.7.1"'
    refute_includes gemfile, 'tag: "v7.4.0"'
    refute_includes gemfile, 'tag: "v7.3.0"'
    assert_includes gemfile, 'github: "bowerbird-app/flatpack", tag: "v0.5.42"'
    assert_includes gemfile, 'gem "flat_pack", "~> 0.5"'
    refute_includes gemfile, 'tag: "v0.2.0"'
    refute_includes gemfile, 'tag: "v0.1.378"'
    refute_includes gemfile, 'tag: "v0.1.377"'
    refute_includes gemfile, "widen_recording_studio_requirement"
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_accessible", tag: "v0.70.0"'
    assert_includes gemfile, 'gem "recording_studio_accessible", "~> 0.70"'
    refute_includes gemfile, 'tag: "v0.55.0"'
    refute_includes gemfile, 'tag: "v0.54.0"'
    refute_includes gemfile, 'tag: "v0.45.1"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_root_switchable", tag: "v0.22.1"'
    assert_includes gemfile, 'gem "recording_studio_root_switchable", "~> 0.22"'
    refute_includes gemfile, 'tag: "v0.16.1"'
    refute_includes gemfile, 'tag: "v0.16.0"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_api", tag: "v1.33.0"'
    assert_includes gemfile, 'gem "recording_studio_api", "~> 1.33"'
    refute_includes gemfile, 'tag: "v1.31.0"'
    refute_includes gemfile, 'tag: "v1.19.0"'
    api_config = File.read(File.expand_path("dummy/config/recording_studio_api.yml", __dir__))
    assert_includes api_config, "root_type: Workspace"
    refute_includes gemfile, 'tag: "v1.15.0"'
    refute_includes gemfile, 'tag: "v1.2.1"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_admin", tag: "v2.34.1"'
    assert_includes gemfile, 'gem "recording_studio_admin", "~> 2.34"'
    refute_includes gemfile, 'tag: "v2.19.1"'
    refute_includes gemfile, 'tag: "v2.19.0"'
    refute_includes gemfile, 'tag: "v2.18.0"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_orderable", tag: "v0.12.4"'
    assert_includes gemfile, 'gem "recording_studio_orderable", "~> 0.12"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_logs", tag: "v0.9.0"'
    assert_includes gemfile, 'gem "recording_studio_logs", "~> 0.9"'
    refute_includes gemfile, 'tag: "v0.8.2"'
    refute_includes gemfile, 'tag: "v0.8.1"'
    refute_includes gemfile, 'tag: "v0.8.0"'
    refute_includes gemfile, 'tag: "v7.0.0"'
    refute_includes gemfile, 'tag: "v2.16.0"'
    refute_includes gemfile, 'tag: "v2.3.0"'
    refute_includes gemfile, 'tag: "v2.8.2"'
    refute_includes gemfile, 'tag: "v6.7.0"'
    refute_includes gemfile, 'tag: "v6.5.0"'
    refute_includes gemfile, 'tag: "v0.1.366"'
    refute_includes gemfile, 'tag: "v0.1.356"'
    refute_includes gemfile, 'tag: "v0.1.341"'
    refute_includes gemfile, 'tag: "v0.43.1"'
    refute_includes gemfile, 'tag: "v0.31.0"'
    refute_includes gemfile, 'tag: "v0.24.2"'
    refute_includes gemfile, 'tag: "v0.23.1"'
    refute_includes gemfile, 'tag: "v0.15.1"'
    refute_includes gemfile, 'tag: "v0.11.3"'
    refute_includes gemfile, 'tag: "v0.18.4"'
    refute_includes gemfile, 'tag: "v0.14.0"'
    refute_includes gemfile, 'tag: "v0.12.3"'
    refute_includes gemfile, 'tag: "v0.7.4"'
    refute_includes gemfile, 'tag: "v0.6.3"'
    refute_includes gemfile, 'tag: "v0.6.1"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_trashable", tag: "v1.3.4"'
    assert_includes gemfile, 'gem "recording_studio_trashable", "~> 1.3"'
    refute_includes gemfile, 'tag: "v1.2.3"'
    refute_includes gemfile, 'tag: "v1.2.0"'
    refute_includes gemfile, 'tag: "v1.0.0"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_cache", tag: "v0.10.0"'
    assert_includes gemfile, 'gem "recording_studio_cache", "~> 0.10"'
    refute_includes gemfile, 'tag: "v0.7.1"'
    refute_includes gemfile, 'tag: "v0.7.0"'
    assert_match(/^gem ["']recording_studio_cache["']/, gemfile)
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_moveable", tag: "v6.1.1"'
    assert_includes gemfile, 'gem "recording_studio_moveable", "~> 6.1"'
    refute_includes gemfile, 'tag: "v6.0.3"'
    refute_includes gemfile, 'tag: "v6.0.1"'
    refute_includes gemfile, 'tag: "v6.0.0"'
    assert_includes gemfile, 'github: "bowerbird-app/RecordingStudio_icons", tag: "v0.5.0"'
    assert_includes gemfile, 'gem "recording_studio_icons", "~> 0.5"'
    refute_includes gemfile, 'tag: "v0.4.2"'
    refute_includes gemfile, 'tag: "v0.4.1"'
    refute_includes gemfile, 'tag: "v0.4.0"'
    refute_includes gemfile, 'tag: "v4.7.0"'
    refute_includes gemfile, 'tag: "v4.1.1"'
    refute_includes gemfile, 'tag: "v0.2.1"'
    refute_includes gemfile, 'tag: "v0.1.209"'
    refute_includes gemfile, "recording_studio/v3.0.0"
    refute_includes gemfile, 'tag: "v4.5.0"'
    refute_includes gemfile, 'tag: "v4.2.2"'
    refute_includes gemfile, 'tag: "v4.2.1"'
    refute_includes gemfile, 'tag: "v4.2.0"'
    refute_includes gemfile, 'tag: "v2.2.0"'
    refute_includes gemfile, 'tag: "v2.1.0"'
    refute_includes gemfile, 'tag: "v0.17.0"'
    refute_includes gemfile, 'tag: "v0.13.0"'
    refute_includes gemfile, 'tag: "v0.10.1"'
    refute_includes gemfile, 'tag: "v0.9.1"'
    refute_includes gemfile, 'tag: "v0.6.7"'
    refute_includes gemfile, 'tag: "v0.1.177"'
    refute_includes gemfile, 'tag: "v0.1.133"'
    refute_includes gemfile, 'tag: "0.3.1"'

    initializer = File.read(
      File.expand_path("dummy/config/initializers/recording_studio_root_switchable.rb", __dir__)
    )
    refute_includes initializer, "config.layout ="

    root_gemfile = File.read(File.expand_path("../Gemfile", __dir__))
    assert_includes root_gemfile, 'github: "bowerbird-app/RecordingStudio", tag: "v7.17.0"'
    assert_includes root_gemfile, 'gem "recording_studio", "~> 7.17"'
    refute_includes root_gemfile, 'tag: "v7.8.0"'
    refute_includes root_gemfile, 'tag: "v7.7.1"'
    refute_includes root_gemfile, 'tag: "v7.4.0"'
    refute_includes root_gemfile, 'tag: "v7.3.0"'
    assert_includes root_gemfile, 'github: "bowerbird-app/flatpack", tag: "v0.5.42"'
    assert_includes root_gemfile, 'gem "flat_pack", "~> 0.5"'
    refute_includes root_gemfile, 'tag: "v0.2.0"'
    refute_includes root_gemfile, 'tag: "v0.1.378"'
    refute_includes root_gemfile, 'tag: "v0.1.377"'
    refute_includes root_gemfile, 'tag: "v7.0.0"'
    refute_includes root_gemfile, 'tag: "v6.7.0"'
    refute_includes root_gemfile, 'tag: "v6.5.0"'
    refute_includes root_gemfile, 'tag: "v0.1.366"'
    refute_includes root_gemfile, 'tag: "v0.1.356"'
    refute_includes root_gemfile, 'tag: "v0.1.341"'
  end

  def test_dummy_schema_includes_accessible_depends_on_recording_id
    schema = File.read(File.expand_path("dummy/db/schema.rb", __dir__))
    migration = File.read(
      File.expand_path(
        "dummy/db/migrate/20260911024811_add_depends_on_recording_id_to_recording_studio_accesses.rb",
        __dir__
      )
    )

    assert_includes schema, 't.uuid "depends_on_recording_id"'
    assert_includes schema, "index_recording_studio_accesses_on_depends_on_recording_id"
    assert_includes migration, "add_column :recording_studio_accesses, :depends_on_recording_id, :uuid"
    assert_includes schema, 'create_table "recording_studio_access_invitations"'
    assert_includes schema, "idx_rs_access_invitations_token_digest"
    invitation_migration = File.read(
      File.expand_path(
        "dummy/db/migrate/20261001000011_create_recording_studio_access_invitations.rb",
        __dir__
      )
    )
    assert_includes invitation_migration, "create_table :recording_studio_access_invitations"
    assert_includes schema, 'create_table "recording_studio_access_constraints"'
    assert_includes schema, "index_recording_studio_access_constraints_on_action"
    assert_includes schema, 'create_table "recording_studio_access_rules"'
    assert_includes schema, "index_recording_studio_access_rules_on_action"
    constraints_migration = File.read(
      File.expand_path(
        "dummy/db/migrate/20261012044255_create_recording_studio_access_constraints.rb",
        __dir__
      )
    )
    rules_migration = File.read(
      File.expand_path(
        "dummy/db/migrate/20261012044256_create_recording_studio_access_rules.rb",
        __dir__
      )
    )
    assert_includes constraints_migration, "create_table :recording_studio_access_constraints"
    assert_includes rules_migration, "create_table :recording_studio_access_rules"

    events_migration = File.read(
      File.expand_path(
        "dummy/db/migrate/20261114090000_add_root_recording_id_to_recording_studio_events.rb",
        __dir__
      )
    )
    events_table = schema[/create_table "recording_studio_events".*?^  end/m]
    assert_includes events_table, 't.uuid "root_recording_id", null: false'
    assert_includes events_table, "index_rs_events_on_root_and_timeline"
    assert_includes events_migration, "add_column :recording_studio_events, :root_recording_id, :uuid"
    assert_includes events_migration, "change_column_null :recording_studio_events, :root_recording_id, false"
  end

  def test_template_does_not_ship_copied_core_hooks_or_base_service
    refute File.exist?(File.expand_path("../lib/recording_studio_metrics/hooks.rb", __dir__))
    refute File.exist?(File.expand_path("../lib/recording_studio_metrics/services/base_service.rb", __dir__))
    refute File.exist?(File.expand_path("../lib/recording_studio_metrics/services/example_service.rb", __dir__))
  end

  def test_template_example_capability_is_not_shipped
    refute File.exist?(File.expand_path("../lib/recording_studio_metrics/capabilities/example.rb", __dir__))
  end

  def test_dummy_app_uses_recording_studio_default_layout
    application_controller_path = File.expand_path("dummy/app/controllers/application_controller.rb", __dir__)
    controller_source = File.read(application_controller_path)

    assert_includes controller_source, "recording_studio_layout"
    assert_includes controller_source, "devise_controller?"
    assert_includes controller_source, "RecordingStudioMetrics.configuration.layout"
    refute_includes controller_source, "UsesDefaultLayout"
    refute_includes controller_source, '"recording_studio/default_layout"'
    refute_includes controller_source, "flat_pack_sidebar"
    refute File.exist?(File.expand_path("dummy/app/views/layouts/flat_pack_sidebar.html.erb", __dir__))
    refute File.exist?(File.expand_path("dummy/app/views/layouts/flat_pack/_sidebar.html.erb", __dir__))
  end

  def test_dummy_login_layout_keeps_flatpack_assets_without_tight_main_offset
    application_layout = File.read(File.expand_path("dummy/app/views/layouts/application.html.erb", __dir__))

    assert_includes application_layout, '<html data-theme="rounded">'
    assert_includes application_layout, 'stylesheet_link_tag "flat_pack/variables"'
    assert_includes application_layout, 'stylesheet_link_tag "flat_pack/application"'
    assert_includes application_layout, 'stylesheet_link_tag "flat_pack/rich_text"'
    assert_includes application_layout, "javascript_importmap_tags"
    assert_includes application_layout, "min-h-screen"
    refute_includes application_layout, "mt-28"
    refute_includes application_layout, "flat_pack_sidebar"
  end

  def test_dummy_drops_flat_pack_heroicons_pin_and_icon_controller
    importmap = File.read(File.expand_path("dummy/config/importmap.rb", __dir__))
    install_page = File.read(File.expand_path("dummy/install_page.html", __dir__))

    refute_includes importmap, "flat_pack/heroicons"
    refute_includes importmap, "icon_controller"
    refute_includes install_page, "flat_pack/heroicons"
    refute_includes install_page, "icon_controller"
    refute_includes install_page, "data-flat-pack--icon-name-value"
  end

  def test_dummy_tailwind_keeps_flatpack_theme_selection_in_flatpack
    tailwind_source = File.read(File.expand_path("dummy/app/assets/tailwind/application.css", __dir__))

    assert_includes tailwind_source, "../../../vendor/engines/flat_pack/app/components"
    assert_includes tailwind_source, "../../../vendor/engines/recording_studio/app/views"
    refute_includes tailwind_source, "vendor/bundle/**/flatpack/app/components"
    refute_includes tailwind_source, "recordingstudio-*"
    refute_includes tailwind_source, "@theme"
    refute_includes tailwind_source, ":root {"
    refute_includes tailwind_source, "--color-fp-primary"

    head_partial = File.read(
      File.expand_path("dummy/app/views/recording_studio/_default_layout_head.html.erb", __dir__)
    )
    assert_includes head_partial, 'stylesheet_link_tag "flat_pack/application"'

    rake_task = File.read(File.expand_path("dummy/lib/tasks/tailwindcss.rake", __dir__))
    assert_includes rake_task, "FlatPack::Engine.root"
    assert_includes rake_task, "RecordingStudio::Engine.root"
    assert_includes rake_task, "tailwindcss:link_engine_sources"
  end

  def test_recording_studio_keeps_strict_recordable_declarations_enabled
    initializer_path = File.expand_path("dummy/config/initializers/recording_studio.rb", __dir__)
    initializer_source = File.read(initializer_path)

    assert_includes initializer_source, "config.require_recordable_declarations = true"
    assert_includes initializer_source, "config.authorize_write"
    assert_includes initializer_source, "next true if root_recording.nil?"
    assert_includes initializer_source, "RecordingStudioAccessible::AccessCreationContext.allowed?"
    refute_includes initializer_source, "->(actor:, **) { actor.present? }"
    refute_includes initializer_source, "allow_unauthorized_writes"
    assert_includes initializer_source,
                    'config.recordable_types = [ "Workspace", "Folder", "Page", "AdminRoot", "AdminSection" ]'
    refute_includes initializer_source, "config.include_children"
    refute_includes initializer_source, "config.features."
    refute_includes initializer_source, "v3"
  end

  def test_dummy_readme_explains_dummy_app_purpose
    readme_path = File.expand_path("dummy/README.md", __dir__)
    readme_source = File.read(readme_path)

    assert_includes readme_source, "This Rails app exists to validate the Recording Studio addon template"
    assert_includes readme_source, "/recording_studio"
    assert_includes readme_source, "redirects to `/`"
    refute_includes readme_source, "flat_pack_sidebar"
  end

  def test_product_readme_is_the_template_guide
    readme = File.read(File.expand_path("../README.md", __dir__))

    assert_includes readme, "RecordingStudio"
    assert_includes readme, "dummy GitHub tag `v7.17.0`"
    refute_includes readme, "dummy GitHub tag `v7.8.0`"
    refute_includes readme, "dummy GitHub tag `v7.7.1`"
    refute_includes readme, "dummy GitHub tag `v7.4.0`"
    refute_includes readme, "dummy GitHub tag `v7.3.0`"
    assert_includes readme, "dummy GitHub tag `v0.5.42`"
    refute_includes readme, "dummy GitHub tag `v0.2.0`"
    refute_includes readme, "dummy GitHub tag `v0.1.378`"
    refute_includes readme, "dummy GitHub tag `v0.1.377`"
    assert_includes readme, "dummy GitHub tag `v0.70.0`"
    refute_includes readme, "dummy GitHub tag `v0.55.0`"
    refute_includes readme, "dummy GitHub tag `v0.54.0`"
    refute_includes readme, "dummy GitHub tag `v0.45.1`"
    assert_includes readme, "dummy GitHub tag `v1.33.0`"
    refute_includes readme, "dummy GitHub tag `v1.31.0`"
    refute_includes readme, "dummy GitHub tag `v1.19.0`"
    refute_includes readme, "dummy GitHub tag `v1.15.0`"
    refute_includes readme, "dummy GitHub tag `v1.2.1`"
    assert_includes readme, "dummy GitHub tag `v2.34.1`"
    refute_includes readme, "dummy GitHub tag `v2.19.1`"
    refute_includes readme, "dummy GitHub tag `v2.19.0`"
    refute_includes readme, "dummy GitHub tag `v2.18.0`"
    refute_includes readme, "dummy GitHub tag `v7.0.0`"
    refute_includes readme, "dummy GitHub tag `v2.16.0`"
    refute_includes readme, "dummy GitHub tag `v2.3.0`"
    refute_includes readme, "dummy GitHub tag `v2.8.2`"
    refute_includes readme, "dummy GitHub tag `v6.7.0`"
    refute_includes readme, "dummy GitHub tag `v6.5.0`"
    refute_includes readme, "dummy GitHub tag `v0.1.366`"
    refute_includes readme, "dummy GitHub tag `v0.1.356`"
    refute_includes readme, "dummy GitHub tag `v0.1.341`"
    refute_includes readme, "dummy GitHub tag `v0.43.1`"
    refute_includes readme, "dummy GitHub tag `v0.31.0`"
    refute_includes readme, "dummy GitHub tag `v0.24.2`"
    refute_includes readme, "dummy GitHub tag `v0.23.1`"
    refute_includes readme, "dummy GitHub tag `v0.18.4`"
    refute_includes readme, "dummy GitHub tag `v0.16.1`"
    refute_includes readme, "dummy GitHub tag `v0.16.0`"
    refute_includes readme, "dummy GitHub tag `v0.15.1`"
    refute_includes readme, "dummy GitHub tag `v0.12.3`"
    refute_includes readme, "dummy GitHub tag `v0.7.4`"
    refute_includes readme, "dummy GitHub tag `v0.6.3`"
    refute_includes readme, "dummy GitHub tag `v0.6.1`"
    refute_includes readme, "dummy GitHub tag `v0.11.3`"
    assert_includes readme, "dummy GitHub tag `v1.3.4`"
    refute_includes readme, "dummy GitHub tag `v1.2.3`"
    refute_includes readme, "dummy GitHub tag `v1.2.0`"
    refute_includes readme, "dummy GitHub tag `v1.0.0`"
    assert_includes readme, "dummy GitHub tag `v6.1.1`"
    refute_includes readme, "dummy GitHub tag `v6.0.3`"
    refute_includes readme, "dummy GitHub tag `v6.0.1`"
    refute_includes readme, "dummy GitHub tag `v6.0.0`"
    assert_includes readme, "dummy GitHub tag `v0.5.0`"
    refute_includes readme, "dummy GitHub tag `v0.4.2`"
    refute_includes readme, "dummy GitHub tag `v0.4.1`"
    refute_includes readme, "dummy GitHub tag `v0.4.0`"
    assert_includes readme, "dummy GitHub tag `v0.9.0`"
    refute_includes readme, "dummy GitHub tag `v0.8.2`"
    refute_includes readme, "dummy GitHub tag `v0.8.1`"
    refute_includes readme, "dummy GitHub tag `v0.8.0`"
    refute_includes readme, "dummy GitHub tag `v0.14.0`"
    assert_includes readme, "dummy GitHub tag `v0.10.0`"
    refute_includes readme, "dummy GitHub tag `v0.7.1`"
    refute_includes readme, "dummy GitHub tag `v0.7.0`"
    assert_includes readme, "dummy GitHub tag `v0.22.1`"
    assert_includes readme, "dummy GitHub tag `v0.12.4`"
    refute_includes readme, "dummy GitHub tag `v4.7.0`"
    refute_includes readme, "dummy GitHub tag `v4.1.1`"
    refute_includes readme, "dummy GitHub tag `v0.2.1`"
    refute_includes readme, "dummy GitHub tag `v0.1.209`"
    refute_includes readme, "dummy GitHub tag `v4.5.0`"
    refute_includes readme, "dummy GitHub tag `v4.2.2`"
    refute_includes readme, "dummy GitHub tag `v4.2.1`"
    refute_includes readme, "dummy GitHub tag `v4.2.0`"
    refute_includes readme, "dummy GitHub tag `v0.17.0`"
    refute_includes readme, "dummy GitHub tag `v0.13.0`"
    refute_includes readme, "dummy GitHub tag `v2.2.0`"
    refute_includes readme, "dummy GitHub tag `v2.1.0`"
    refute_includes readme, "dummy GitHub tag `v0.6.7`"
    refute_includes readme, "v0.1.177"
    refute_includes readme, "v0.9.1"
    refute_includes readme, "v0.1.133"
    refute_includes readme, "v3 declarations"
    refute_includes readme, "RecordingStudio v3"
    refute_includes readme, "ExampleService"
    refute_includes readme, "recording_studio/v3.0.0"
  end

  def test_dummy_home_page_uses_demo_title_only
    view_path = File.expand_path("dummy/app/views/home/index.html.erb", __dir__)
    view_source = File.read(view_path)

    assert_includes view_source, 'title: "Metrics Demo"'
    assert_includes view_source, "RecordingStudioMetrics.execute"
    assert_includes view_source, "FlatPack::Card::Component"
    assert_includes view_source, "background: :default"
    assert_includes view_source, "background: :none, border: :default"
    assert_includes view_source, "dummy_page_nav"
    refute_includes view_source, "style:"
    refute_includes view_source, "variant: :h1"
    refute_includes view_source, 'title: "Demo"'
    refute_includes view_source, "FlatPack::Breadcrumb::Component"
  end

  def test_dummy_docs_pages_use_minimal_flatpack_documentation_components
    docs_view_paths = Dir[File.expand_path("dummy/app/views/docs/*.html.erb", __dir__)].reject do |view_path|
      File.basename(view_path).start_with?("_")
    end
    refute_empty docs_view_paths

    docs_view_paths.each do |view_path|
      view_source = File.read(view_path)

      assert_includes view_source, "dummy_page_nav"
      assert_includes view_source, "subtitle:"
      refute_includes view_source, "FlatPack::PageTitle::Component"
      refute_includes view_source, "FlatPack::Card::Component"
      refute_includes view_source, "FlatPack::Breadcrumb::Component"
    end

    methods_view = File.read(File.expand_path("dummy/app/views/docs/methods.html.erb", __dir__))
    assert_includes methods_view, "FlatPack::SectionTitle::Component"
    assert_includes methods_view, "FlatPack::CodeBlock::Component"

    gem_views_view = File.read(File.expand_path("dummy/app/views/docs/gem_views.html.erb", __dir__))
    assert_includes gem_views_view, "FlatPack::Table::Component"
    refute_includes gem_views_view, "FlatPack::List::Component"

    recordable_types_view = File.read(File.expand_path("dummy/app/views/docs/recordable_types.html.erb", __dir__))
    assert_includes recordable_types_view, "FlatPack::List::Component"
    refute_includes recordable_types_view, "v3 parent/root"

    recordings_tree_view = File.read(File.expand_path("dummy/app/views/docs/recordings_tree.html.erb", __dir__))
    assert_includes recordings_tree_view, "FlatPack::Tree::Component"
    refute_includes recordings_tree_view, "Current structure"
    refute_includes recordings_tree_view, "This tree is generated from RecordingStudio::Recording records"
  end

  def test_dummy_recordings_tree_view_omits_structure_section_copy
    recordings_tree_view = File.read(File.expand_path("dummy/app/views/docs/recordings_tree.html.erb", __dir__))

    assert_includes recordings_tree_view, 'title: "Recordings tree"'
    assert_includes recordings_tree_view, "FlatPack::Tree::Component"
    recording_tree_partial = File.read(File.expand_path("dummy/app/views/docs/_recording_tree_node.html.erb", __dir__))
    assert_includes recording_tree_partial, "parent_builder.node"
    refute_includes recordings_tree_view, "Current structure"
    refute_includes recordings_tree_view, "This tree is generated from RecordingStudio::Recording records"
  end

  def test_engine_does_not_ship_a_home_view
    view_path = File.expand_path("../app/views/recording_studio_metrics/home/index.html.erb", __dir__)

    refute File.exist?(view_path)
  end
end
