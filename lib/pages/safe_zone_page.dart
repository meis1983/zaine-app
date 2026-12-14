/// 安全围栏管理页面
///
/// 【v1.93.0】设置和管理地理围栏（安全区域）
library;

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../theme/theme_helper.dart';
import '../services/safety/safe_zone_service.dart';
import '../services/platform/location_service.dart';
import '../l10n/i18n.dart';

class SafeZonePage extends StatefulWidget {
  const SafeZonePage({super.key});

  @override
  State<SafeZonePage> createState() => _SafeZonePageState();
}

class _SafeZonePageState extends State<SafeZonePage> {
  final SafeZoneMonitor? _service = getSafeZoneService();
  List<SafeZone> _fences = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFences();
  }

  Future<void> _loadFences() async {
    await _service?.init();
    await _service?.checkAllFences(); // 更新状态
    final fences = await _service?.getAllFences() ?? [];
    if (mounted) {
      setState(() {
        _fences = fences;
        _isLoading = false;
      });
    }
  }

  Future<void> _addFence() async {
    // 先请求权限
    final status = await Permission.locationWhenInUse.request();
    if (!status.isGranted) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text(tr.s647), backgroundColor: Colors.orange),
        );
      }
      return;
    }

    // 获取当前位置作为默认围栏中心
    Position? pos;
    try {
      pos = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    } catch (_) {}

    if (!mounted) return;

    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (ctx) => _AddFenceDialog(initialLat: pos?.latitude, initialLng: pos?.longitude),
    );

    if (result == null || !mounted) return;

    final type = switch (result['type']) {
      'home' => SafeZoneType.home,
      'work' => SafeZoneType.work,
      _ => SafeZoneType.custom,
    };

    await _service?.addFence(
      name: result['name']!,
      latitude: double.parse(result['latitude']!),
      longitude: double.parse(result['longitude']!),
      radius: double.parse(result['radius'] ?? '200'),
      type: type,
    );

    await _loadFences();
  }

  Future<void> _toggleFence(String id) async {
    await _service?.toggleFence(id);
    await _loadFences();
  }

  Future<void> _deleteFence(SafeZone fence) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Text(tr.s648),
        content: Text(tr.s649(fence.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child:  Text(tr.s016)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child:  Text(tr.s038),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _service?.removeFence(fence.id);
      await _loadFences();
    }
  }

  Future<void> _clearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
        title:  Text(tr.s650),
        content:  Text(tr.s651),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child:  Text(tr.s016)),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child:  Text(tr.s652),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _service?.clearAll();
      await _loadFences();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ZaiNeColors.scaffoldBg(),
      appBar: AppBar(
        title:  Text(tr.s653),
        backgroundColor: ZaiNeColors.cardBg(),
        foregroundColor: ZaiNeColors.textPrimary(),
        elevation: 0,
        actions: [
          if (_fences.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: _clearAll,
              tooltip: tr.s654,
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _fences.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(ZaiNeSpacing.lg),
                  itemCount: _fences.length,
                  itemBuilder: (context, index) => _buildFenceCard(_fences[index]),
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addFence,
        icon: const Icon(Icons.add),
        label:  Text(tr.s655),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(ZaiNeSpacing.xl),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.fence, size: 64, color: Colors.blue.shade300),
          ),
          const SizedBox(height: ZaiNeSpacing.xl),
           Text(
            tr.s656,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: ZaiNeSpacing.sm),
          Text(
            tr.s657,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: ZaiNeColors.textSecondary()),
          ),
          const SizedBox(height: ZaiNeSpacing.xl),
          ElevatedButton.icon(
            onPressed: _addFence,
            icon: const Icon(Icons.add),
            label:  Text(tr.s658),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.small)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFenceCard(SafeZone fence) {
    final isInside = fence.status == SafeZoneStatus.inside;
    final isOutside = fence.status == SafeZoneStatus.outside;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ZaiNeRadius.card),
        side: BorderSide(
          color: isOutside
              ? Colors.orange.shade300
              : ZaiNeColors.borderColor(),
        ),
      ),
      margin: const EdgeInsets.only(bottom: ZaiNeSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(ZaiNeSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // 类型图标
                Container(
                  padding: const EdgeInsets.all(ZaiNeSpacing.sm),
                  decoration: BoxDecoration(
                    color: fence.enabled
                        ? (isInside ? Colors.green.shade50 : Colors.orange.shade50)
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(ZaiNeRadius.input),
                  ),
                  child: Icon(
                    _getTypeIcon(fence.type),
                    size: 22,
                    color: fence.enabled
                        ? (isInside ? Colors.green : Colors.orange)
                        : Colors.grey,
                  ),
                ),
                const SizedBox(width: ZaiNeSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fence.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: ZaiNeSpacing.xxs),
                      Text(
                        tr.s659(fence.typeLabel, fence.radius.toStringAsFixed(0)),
                        style: TextStyle(fontSize: 12, color: ZaiNeColors.textSecondary()),
                      ),
                    ],
                  ),
                ),
                // 状态标签
                if (fence.enabled)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isInside ? Colors.green.shade50 : Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(ZaiNeRadius.small),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isInside ? Icons.check_circle : Icons.warning_amber,
                          size: 14,
                          color: isInside ? Colors.green.shade600 : Colors.orange.shade600,
                        ),
                        const SizedBox(width: ZaiNeSpacing.xs),
                        Text(
                          fence.statusLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isInside ? Colors.green.shade700 : Colors.orange.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: ZaiNeSpacing.md),
            // 操作按钮行
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // 开关
                Text(
                  fence.enabled ? tr.s660 : tr.s661,
                  style: TextStyle(
                    fontSize: 12,
                    color: fence.enabled ? Colors.green : Colors.grey,
                  ),
                ),
                Switch(
                  value: fence.enabled,
                  activeThumbColor: Colors.green,
                  onChanged: (_) => _toggleFence(fence.id),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                const SizedBox(width: ZaiNeSpacing.sm),
                TextButton(
                  onPressed: () => _deleteFence(fence),
                  style: TextButton.styleFrom(foregroundColor: Colors.red.shade400),
                  child:  Text(tr.s038),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  IconData _getTypeIcon(SafeZoneType type) {
    switch (type) {
      case SafeZoneType.home:
        return Icons.home;
      case SafeZoneType.work:
        return Icons.work;
      case SafeZoneType.custom:
        return Icons.location_on;
    }
  }
}

/// 添加围栏对话框
class _AddFenceDialog extends StatefulWidget {
  final double? initialLat;
  final double? initialLng;

  const _AddFenceDialog({this.initialLat, this.initialLng});

  @override
  State<_AddFenceDialog> createState() => _AddFenceDialogState();
}

class _AddFenceDialogState extends State<_AddFenceDialog> {
  final _nameController = TextEditingController();
  final _latController = TextEditingController();
  final _lngController = TextEditingController();
  final _radiusController = TextEditingController(text: '200');
  final _searchController = TextEditingController();
  String _selectedType = 'home';

  // 地点搜索（正向地理编码）
  bool _searching = false;
  List<PlaceSearchResult> _searchResults = [];
  String? _searchError;
  String? _pickedAddress; // 用户从结果里选中的地点地址

  @override
  void initState() {
    super.initState();
    if (widget.initialLat != null) {
      _latController.text = widget.initialLat!.toStringAsFixed(6);
    }
    if (widget.initialLng != null) {
      _lngController.text = widget.initialLng!.toStringAsFixed(6);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _latController.dispose();
    _lngController.dispose();
    _radiusController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  /// 搜索地点：调用系统原生正向地理编码，结果补逆地理出可读地址
  Future<void> _doSearch() async {
    final q = _searchController.text.trim();
    if (q.isEmpty) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _searching = true;
      _searchError = null;
      _searchResults = [];
    });
    try {
      final results = await LocationService.searchPlaces(q);
      if (!mounted) return;
      setState(() {
        _searching = false;
        _searchResults = results;
        if (results.isEmpty) _searchError = tr.z1011;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _searchError = tr.z1011;
      });
    }
  }

  /// 选中搜索结果：填坐标；名称框空则自动填地点名
  void _pickPlace(PlaceSearchResult r) {
    setState(() {
      _latController.text = r.latitude.toStringAsFixed(6);
      _lngController.text = r.longitude.toStringAsFixed(6);
      _pickedAddress = r.address;
      if (_nameController.text.trim().isEmpty) {
        _nameController.text = r.address;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.card)),
      title:  Row(
        children: [
          Icon(Icons.fence, color: Colors.blue, size: 24),
          SizedBox(width: ZaiNeSpacing.sm),
          Text(tr.s662),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 围栏名称
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: tr.s663,
                hintText: tr.s664,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.input)),
                isDense: true,
              ),
            ),
             SizedBox(height: ZaiNeSpacing.md),

            // 围栏类型
             Text(tr.s665, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
             SizedBox(height: ZaiNeSpacing.tight),
            SegmentedButton<String>(
              segments:  [
                ButtonSegment(value: 'home', label: Text(tr.s666)),
                ButtonSegment(value: 'work', label: Text(tr.s667)),
                ButtonSegment(value: 'custom', label: Text(tr.s184)),
              ],
              selected: {_selectedType},
              onSelectionChanged: (v) => setState(() => _selectedType = v.first),
              style: ButtonStyle(visualDensity: VisualDensity.compact),
            ),
            const SizedBox(height: ZaiNeSpacing.md),

            // 半径
            TextField(
              controller: _radiusController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => FocusScope.of(context).unfocus(),
              decoration: InputDecoration(
                labelText: tr.s668,
                hintText: tr.s669,
                // 【修复】label 已含「米」，去掉 prefixText 避免框内重复显示「米200」
                // 【修复 v1.98.2】iOS numberPad 无"完成"键 → 加"完成"按钮，解决数字键盘"关不掉"
                suffix: GestureDetector(
                  onTap: () => FocusScope.of(context).unfocus(),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Text(tr.z0487, style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600)),
                  ),
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.input)),
                isDense: true,
              ),
            ),
            const SizedBox(height: ZaiNeSpacing.md),

            // 【修复】坐标区：搜索地点为主（记不住经纬度也能加围栏），手动坐标折叠兜底
            Text(tr.z1008, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: ZaiNeSpacing.tight),
            TextField(
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _doSearch(),
              decoration: InputDecoration(
                hintText: tr.z1009,
                prefixIcon: const Icon(Icons.search, size: 18),
                suffixIcon: _searching
                    ? const Padding(
                        padding: EdgeInsets.all(10),
                        child: SizedBox(
                          width: 16, height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : IconButton(
                        icon: const Icon(Icons.search),
                        tooltip: tr.z1010,
                        onPressed: _doSearch,
                      ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.input)),
                isDense: true,
              ),
            ),
            // 搜索结果：点选即自动填坐标 + 名称
            if (_searchResults.isNotEmpty) ...[
              const SizedBox(height: ZaiNeSpacing.tight),
              Container(
                constraints: const BoxConstraints(maxHeight: 150),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(ZaiNeRadius.input),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: _searchResults.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final r = _searchResults[i];
                    final picked = _pickedAddress == r.address;
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        picked ? Icons.check_circle : Icons.place_outlined,
                        color: picked ? Colors.green : Colors.blue,
                        size: 20,
                      ),
                      title: Text(r.address, style: const TextStyle(fontSize: 12)),
                      subtitle: Text(
                        '${r.latitude.toStringAsFixed(4)}, ${r.longitude.toStringAsFixed(4)}',
                        style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                      ),
                      onTap: () => _pickPlace(r),
                    );
                  },
                ),
              ),
            ],
            if (_searchError != null) ...[
              const SizedBox(height: ZaiNeSpacing.tight),
              Text(_searchError!, style: TextStyle(fontSize: 12, color: Colors.orange.shade700)),
            ],
            if (_pickedAddress != null) ...[
              const SizedBox(height: ZaiNeSpacing.tight),
              Container(
                padding: const EdgeInsets.all(ZaiNeSpacing.sm),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(ZaiNeRadius.button),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, size: 16, color: Colors.green.shade600),
                    const SizedBox(width: ZaiNeSpacing.tight),
                    Expanded(
                      child: Text(
                        '${tr.z1012}: $_pickedAddress',
                        style: TextStyle(fontSize: 12, color: Colors.green.shade700),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: ZaiNeSpacing.sm),
            // 手动输入坐标（折叠兜底：搜索无结果 / 手上有精确坐标时用）
            ExpansionTile(
              title: Text(tr.s671, style: const TextStyle(fontSize: 13)),
              initiallyExpanded: false,
              childrenPadding: const EdgeInsets.only(bottom: ZaiNeSpacing.sm),
              children: [
                TextField(
                  controller: _latController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    labelText: tr.s672,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.input)),
                    isDense: true,
                  ),
                ),
                const SizedBox(height: ZaiNeSpacing.sm),
                TextField(
                  controller: _lngController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => FocusScope.of(context).unfocus(),
                  decoration: InputDecoration(
                    labelText: tr.s673,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(ZaiNeRadius.input)),
                    isDense: true,
                  ),
                ),
              ],
            ),

            if (_latController.text.isEmpty || _lngController.text.isEmpty) ...[
              Container(
                padding: const EdgeInsets.all(ZaiNeSpacing.sm),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(ZaiNeRadius.button),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, size: 16, color: Colors.blue.shade400),
                    const SizedBox(width: ZaiNeSpacing.tight),
                    Expanded(
                      child: Text(
                        tr.s674,
                        style: TextStyle(fontSize: 12, color: Colors.blue.shade600),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child:  Text(tr.s016),
        ),
        ElevatedButton(
          onPressed: () {
            if (_nameController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(content: Text(tr.s675), backgroundColor: Colors.orange),
              );
              return;
            }
            Navigator.pop(context, {
              'name': _nameController.text.trim(),
              'type': _selectedType,
              'latitude': _latController.text,
              'longitude': _lngController.text,
              'radius': _radiusController.text,
            });
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
          child:  Text(tr.s676),
        ),
      ],
    );
  }
}
