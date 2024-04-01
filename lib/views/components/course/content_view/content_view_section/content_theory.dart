import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show AppColors, AppText;

class ContentTheory extends StatelessWidget {
  const ContentTheory({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //title
          Text(
            'Paxox vs Raft: have we reached consenss on distributed consenss? - Heidi Howard and Richard Mortier (niversity of Cambridge)',
            style: AppText.title_20_7.copyWith(color: AppColors.black),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 20),
          //digital library and workshop
          Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Link for discover:',
                  style: AppText.title_18_4.copyWith(color: AppColors.black),
                ),
                const SizedBox(height: 10),
                Text(
                  'Digital library: dl.acm.org/doi/abs/10.1145/3380787.33393681',
                  style: AppText.title_16_4.copyWith(color: AppColors.black),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Text(
                  'Workshop: papoc-worshop.github.io/2020/',
                  style: AppText.title_16_4.copyWith(color: AppColors.black),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Abstract:',
            style: AppText.title_18_4.copyWith(color: AppColors.black),
          ),
          const SizedBox(height: 20),
          Text(
            "Distributed consensus is a fundamental primitive for constructing fault-tolerant, strongly-consistent distributed systems. Though many distributed consensus algorithms have been proposed, just two dominate production systems: Paxos, the traditional, famously subtle, algorithm; and Raft, a more recent algorithm positioned as a more understandable alternative to Paxos.\n\nIn this paper, we consider the question of which algorithm, Paxos or Raft, is the better solution to distributed consensus? We analyse both to determine exactly how they differ by describing a simplified Paxos algorithm using Raft's terminology and pragmatic abstractions.We find that both Paxos and Raft take a very similar approach to distributed consensus, differing only in their approach to leader election. Most notably, Raft only allows servers with up-to-date logs to become leaders, whereas Paxos allows any server to be leader provided it then updates its log to ensure it is up-to-date. Raft's approach is surprisingly efficient given its simplicity as, unlike Paxos, it does not require log entries to be exchanged during leader election. We surmise that much of the understandability of Raft comes from the paper's clear presentation rather than being fundamental to the underlying algorithm being presented.:",
            style: AppText.title_16_4.copyWith(color: AppColors.black),
          ),
        ],
      ),
    );
  }
}
