# UnrealDirectMcp (UE5 Editor Plugin)

Nwiro olmadan doğrudan UE içinde çalışan temel MCP server plugin.

## Konum
`UnrealDirectMcp/`

## Sağlanan Endpoint
- `POST http://127.0.0.1:5354/mcp`

## Desteklenen MCP Metotları
- `initialize`
- `tools/list`
- `tools/call`

## Tool Durumu
- `tools/list`: `Resources/tool_catalog.json` içinden 210 tool yayınlar.
- Güncel durum (2026-05-23):
  - Toplam tool: `210`
  - Gerçek implementasyon: `120` (`implemented-210.txt`)
  - Placeholder: `90` (`placeholders-210.txt`)
- Şu an gerçek implementasyon:
  - `get_level_info`
  - `get_level_actors`
  - `spawn_actor`
  - `transform_actor`
  - `duplicate_actor`
  - `rename_actor`
  - `attach_actor`
  - `detach_actor`
  - `select_actor`
  - `delete_actor`
  - `get_actor_property`
  - `set_actor_property`
  - `get_project_info`
  - `open_level`
  - `save_level`
  - `execute_python`
  - `get_world_settings`
  - `set_world_settings`
  - `get_project_settings`
  - `set_project_settings`
  - `new_level`
  - `create_basic_level`
  - `get_build_configuration`
  - `list_project_modules`
  - `get_map_check_errors`
  - `take_screenshot`
  - `set_time_of_day` (`preset`: `day|noon|sunset|night`)
  - `create_spline_actor`
  - `get_world_partition_info`
  - `pie_list_actors`
  - `pie_spawn_actor`
  - `pie_teleport_actor`
  - `pie_destroy_actor`
  - `get_spline_info`
  - `add_spline_point`
  - `remove_spline_point`
  - `set_spline_point`
  - `set_spline_closed`
  - `set_spline_point_type`
  - `spawn_sound`
  - `undo`
  - `redo`
  - `read_log`
  - `list_resources`
  - `read_resource`
  - `read_file`
  - `write_file`
  - `delete_file`
  - `rename_file`
  - `pie_console_command`
  - `get_game_framework_info`
  - `get_navigation_info`
  - `build_navigation`
  - `query_navigation_path`
  - `get_physics_info`
  - `get_sound_info`
  - `set_game_mode`
  - `set_fog`
  - `set_sky_atmosphere`
  - `set_post_process`
- Diğer tool'lar geçici olarak `stub` yanıtı döner (`success:false, stub:true`).

## Oturum Notları (2026-05-10)
- Plugin `MyProject2/Plugins/UnrealDirectMcp` altına entegre edildi ve `.uproject` içinde enable edildi.
- UE5.7 için derleme uyumluluğu düzeltildi (`HTTPServer` module adı, route bind, include yolları, modül bağımlılıkları).
- `tool_catalog.json` Nwiro listesinden taşındı ve `tools/list` üzerinden 210 tool yayınlanıyor.
- `execute_python` stub olmaktan çıkarıldı ve editor command (`py ...`) üzerinden çalışır hale getirildi.
- Actor lookup geliştirildi: önce exact (`name/label`), sonra case-insensitive `contains` fallback.
- Canlı doğrulanan örnekler: `initialize`, `spawn_actor`, `duplicate_actor`, `attach/detach`, `transform_actor`, `delete_actor`, `get_project_info`, `take_screenshot`, `open_level`, `save_level`.
- Not: 33 tool için henüz tek seferlik otomatik `pass/fail` smoke-test raporu alınmadı; bir sonraki adımda önerilir.

## Kurulum
1. `UnrealDirectMcp` klasörünü UE projenin altına kopyala:
   - `<YourProject>/Plugins/UnrealDirectMcp`
2. `.uproject` içinde plugin'i enable et (veya UE Plugin UI'dan aç).
3. Projeyi regenerate + build et.
4. Unreal Editor açıldığında logda şu satırı gör:
   - `UnrealDirectMcp started on http://127.0.0.1:5354/mcp`

## MCP Config Örneği
```json
{
  "mcpServers": {
    "ue5-direct": {
      "type": "http",
      "url": "http://localhost:5354/mcp"
    }
  }
}
```

## Not
Bu v0.1.0+ katalog iskeletidir. Sıradaki adımda stub tool'ları gruplar halinde gerçek implementasyona çevireceğiz (`actor`, `blueprint`, `material`, `asset`).
