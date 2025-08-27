String normalizeThumbnailUrl(String? url) {
  if (url == null || url.isEmpty) return '';
  if (url.startsWith('http://')) return url.replaceFirst('http://', 'https://');
  return url;
}