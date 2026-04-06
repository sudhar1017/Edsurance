import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void moduleNavigate({
  required BuildContext context,
  required String type,
  required String moduleName,
  required String page,
  String? complementary,
}) {
  print(moduleName);

  print(type);
  print(type);
  switch (type.toLowerCase()) {
    case 'pdf':
      if (complementary == null) {
        context.push('/ebook/$moduleName/$page/$type');
      } else {
        context.push('/ebook/$moduleName/$page/$type?complementary=$complementary');
      }
      break;
    case 'url':
      context.push('/ebook/$moduleName/$page/$type');
      break;

    case 'poster':
      context.push('/motivational/$moduleName/$page/$type');
      break;

    case 'video':
      if (complementary == null) {
        context.push('/artOfParenting/$moduleName/$page/$type');
      } else {
        context.push(
          '/artOfParenting/$moduleName/$page/$type?complementary=$complementary',
        );
      }

      break;

    case 'audio':
      context.push('/powerTalks/$moduleName/$page/$type');
      break;

    case 'live interaction':

      context.push('/videoCounseling/$moduleName/$type/$page');
      break;

    case 'alert':
      context.push('/jobOpportunity/$moduleName/$type/$page');
      break;

    case 'assessment':
      context.push('/assessmentTopic/$moduleName/$page');
      break;
  }
}
