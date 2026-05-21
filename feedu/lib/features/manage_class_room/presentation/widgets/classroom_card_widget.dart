import 'package:easy_localization/easy_localization.dart';
import 'package:feedu/features/sub/qr_code_generator/presentation/pages/qr_code_generator_feature_widget.dart';
import 'package:feedu/features/sub/request_message/presentation/pages/request_message_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class JoinRequestData {
  final String name;
  final String initials;
  const JoinRequestData({required this.name, required this.initials});
}

class ClassroomCardWidget extends StatelessWidget {
  final String classroomId;
  final String title;
  final String batchInfo;
  final String studentsLabel;
  final bool isActive;
  final String? inviteCode;
  final List<JoinRequestData> joinRequests;

  const ClassroomCardWidget({
    super.key,
    required this.title,
    required this.batchInfo,
    required this.studentsLabel,
    required this.isActive,
    this.inviteCode,
    this.joinRequests = const [],
    required this.classroomId,
  });

  @override
  Widget build(BuildContext context) {
    // Get theme-aware text color.
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Container(
      decoration: BoxDecoration(
        // Theme-aware card color (white in light, dark grey in dark).
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            // Green strip on the left (Active only)
            if (isActive) Container(width: 4, color: const Color(0xFF10B981)),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header: Title + Badge
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  // Theme-aware title color.
                                  color: onSurface,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                batchInfo,
                                style: TextStyle(
                                  // Theme-aware secondary text.
                                  color: onSurface.withValues(alpha: 0.6),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _StatusBadge(isActive: isActive),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Students count
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline,
                          size: 16,
                          // Theme-aware icon color.
                          color: onSurface.withValues(alpha: 0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          studentsLabel,
                          style: TextStyle(
                            color: onSurface.withValues(alpha: 0.7),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    // Active extras
                    if (isActive && inviteCode != null) ...[
                      const SizedBox(height: 12),
                      _InviteCodeBox(code: inviteCode!),
                    ],
                    if (isActive && joinRequests.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      _JoinRequestsBox(requests: joinRequests),
                    ],

                    const SizedBox(height: 12),
                    Divider(
                      height: 0.2,
                      thickness: 1,
                      //indent:,
                      endIndent: 20,
                      color: Colors.blueGrey.withValues(alpha: 0.5),
                    ),

                    Row(
                      children: [
                        QrCodeGeneratorFeatureWidget(classRoomId: classroomId),
                        Gap(12),
                      ],
                    ),

                    RequestMessageFeatureWidget(bootcampId: classroomId),
              
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Active / Inactive badge (brand accent colors, stay the same).
class _StatusBadge extends StatelessWidget {
  final bool isActive;
  const _StatusBadge({required this.isActive});

  @override
  Widget build(BuildContext context) {
    final bg = isActive ? const Color(0xFFD1FAE5) : const Color(0xFFF3F4F6);
    final fg = isActive ? const Color(0xFF047857) : const Color(0xFF6B7280);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isActive ? 'Active'.tr() : 'Inactive'.tr(),
        style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// Invite code box (brand accent, stays light blue).
class _InviteCodeBox extends StatelessWidget {
  final String code;
  const _InviteCodeBox({required this.code});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF2FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Invite_Code'.tr(),
                style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
              ),
              const SizedBox(height: 2),
              Text(
                code,
                style: const TextStyle(
                  color: Color(0xFF4F46E5),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  letterSpacing: 3,
                ),
              ),
            ],
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4F46E5),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            child: Text(
              'Share_QR'.tr(),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

// Join requests box (brand accent, stays light red).
class _JoinRequestsBox extends StatelessWidget {
  final List<JoinRequestData> requests;
  const _JoinRequestsBox({required this.requests});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFEE2E2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Join_Requests'.tr(
              namedArgs: {'count': requests.length.toString()},
            ),
            style: const TextStyle(
              color: Color(0xFFDC2626),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ...requests.map(
            (r) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: const Color(0xFF1E3A8A),
                    child: Text(
                      r.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    r.name,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Accept'.tr()),
                  ),
                  const SizedBox(width: 6),
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFDC2626),
                      side: const BorderSide(color: Color(0xFFDC2626)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text('Deny'.tr()),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
