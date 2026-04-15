
import 'package:chat_amir_26/states/all_members_state_notifier.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../data/repositories/chat_repository_impl.dart';
import '../../data/sources/chat_remote_data_source.dart';
import '../../domain/repositories/chat_repository.dart';


final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(ChatRemoteDataSource());
});

final communityChatProvider = StateNotifierProvider<CommunityChatNotifier,
    AsyncValue<List<QueryDocumentSnapshot>>>((ref) {
  final repo = ref.watch(chatRepositoryProvider);
  return CommunityChatNotifier(repo);
});
