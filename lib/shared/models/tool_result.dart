enum ToolResultStatus { idle, success, error, empty }

class ToolResult {
  const ToolResult({
    required this.status,
    this.title,
    this.message,
    this.content,
  });

  const ToolResult.idle()
    : status = ToolResultStatus.idle,
      title = null,
      message = null,
      content = null;

  const ToolResult.success({
    required String this.content,
    this.title,
    this.message,
  }) : status = ToolResultStatus.success;

  const ToolResult.error({required String this.message, this.title})
    : status = ToolResultStatus.error,
      content = null;

  const ToolResult.empty({required String this.message, this.title})
    : status = ToolResultStatus.empty,
      content = null;

  final ToolResultStatus status;
  final String? title;
  final String? message;
  final String? content;
}
