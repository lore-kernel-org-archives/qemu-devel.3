Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68EB606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=G6+xhFgf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbD8K-0003XT-SG; Wed, 09 Dec 2026 03:34:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbD8J-0003Wy-4U
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:34:39 -0500
Received: from mail-westusazlp170120002.outbound.protection.outlook.com
 ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kevinhuan@nvidia.com>)
 id 1xbD8G-0002lg-UR
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 03:34:38 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WjeLZfG1F3h2ZCHNWLCHYbtQ/rGt7Q1kMwbAa5yxYh+XeLlhRUDU2KWiYfsQ1Pldikrfw9epjCPUePLR2hrTa0SMyGg9TTASVBIcYN5WcxdHVGzbPUQARF8KT1rZoakLYyk0blPRvchy47OgTRrsa5NzpAuHnzIhKLOi5FuyyvD3ir2vlY0fpd25RFGq5aj/XqlYBWYbpQbbBADeTibgJCxzyPj4wDAnQgrHuZ27A8sHS1O7ciJxhAdlpGmFv+xjNsiGdfr+e9Den1Vt47F98/UExaR1TJ7Yg1F6KsH4rQr3DFzo1Qdl8AXck0ZYY9oziY79yTYi+Uq1uDcRkG5nJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uZoCfhLncY3p5hH7Gtya8tZ4+Q2k2ljAsooSv31FzF4=;
 b=ZJQPL3rYkjnl095DnVt89THP/pgUyvJxgqM6XPr+b6VWZaRZJBMU2yVpxp+27kiYKyL544Y9lwp2wg3Pf9BUsu1FnDPEMGz68FSdI/SrB3Y7osnFdMElBjWikcdy4I353I6TCdJjyKv1QMtgQBmMiyB9qJ5N3i4ikL+wJ2X4RzlODcpRkFfY7m/Nz8OhMdLX0KDVc7ShFvxa7Qg6iLiC5ii+wu2bz7Dx0NEpctS1pJh7F9VOgC/QR5EoZkreHdMID4C2LonawyuoWegviT3BpIOa6FdAon48fstTXGeLdtzDAFCAQ0yY+UM2DMWPvKGLWiDdQr859uoVnYB9yuzT+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uZoCfhLncY3p5hH7Gtya8tZ4+Q2k2ljAsooSv31FzF4=;
 b=G6+xhFgfJC/itTMAcZwPMJT5rn4WSRMLzv5+n17X+sX0LN6YVyESpPfGe5hTJlPGvfM0oXiIh0stjrn4N+qv0FnBqm+B1lG3682CvxF3wBmrNYDnvge/1toXYXNWha4JE8K7iuvox7W0xmdC7j2yuNZbile3VpOwx+t3my4e0vn1pdMxJRsxhpRXatkH3zBu3TdzaQVdgqkiLmYoMvflJHVvEARrY1M3zgWW/xD+KPEURaN7vdx5didQnjoIX+3idovik1hjQKiqTc8zb7KyipDHiKmLqurhQweSvIwio7tc4sO1p6LQj6x+RCJdIdhT5jnFLAe7raPIy/h0/NPVdw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9358.namprd12.prod.outlook.com (2603:10b6:408:201::12)
 by DS0PR12MB7850.namprd12.prod.outlook.com (2603:10b6:8:146::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 08:34:28 +0000
Received: from LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc]) by LV8PR12MB9358.namprd12.prod.outlook.com
 ([fe80::64c:99ae:83fe:13bc%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 08:34:28 +0000
From: Kevin Huang <kevinhuan@nvidia.com>
To: qemu-devel@nongnu.org
Cc: jic23@kernel.org, junjie.cao@linux.dev, anisa.su@samsung.com,
 linux-cxl@vger.kernel.org, mochs@nvidia.com
Subject: [PATCH] hw/cxl: Decode Set Feature flags and offset as little-endian
Date: Wed,  9 Dec 2026 16:34:11 +0800
Message-ID: <20261209083411.9113-1-kevinhuan@nvidia.com>
X-Mailer: git-send-email 2.50.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0027.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::22) To LV8PR12MB9358.namprd12.prod.outlook.com
 (2603:10b6:408:201::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PR12MB9358:EE_|DS0PR12MB7850:EE_
X-MS-Office365-Filtering-Correlation-Id: f32664a9-e5e2-46be-0d29-08df55cf3d39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|56012099006|261022115727099003|261026135527099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261022075727099003|261026130827099003|261022113327099003|261021135927099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021133027099003|261021130227099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: O/0jHpExjuOstlxERvML9N0/YFSTg2S5YfN4Z0Ni5oHH6pcor/SOcHkTsW26HzdhV6uynHuijDVxVezsVcoaM/o9QkfhMQOEN2I2Z6cCGW4VRLjVmtEkQg0M5uKLeoX+K5HmixXdG6KKt9OkATeVh+/12/TqYnNdyUOMAKUAKI7mHfPP6A7T4+I275QDMZDT7JhnSq8ntnSQrQkZtnBTZI6SMM9yLZNmNpXRpHADcKbifz1GoqYZTszKo2Mo/6e5boyDd2iuasVMHuDcH7/ja/xlG3kPYMRm5DBOBXKmrD/PeUTgN8vKRdeu+nJ+xSeIPO5tF1ePmdoyRbcONgxPvxbq6GQrDnnm7G+ZN3wpeOTRYl4XoZFXl13SaltCxaIqJKnJ0KbAMxOa+9E3YUuQQe0NXg2EQ0iVuPLI+zkiF3G2zs43pw7oigIFS4j/VeDsFpNPjXQnzycTZoM19RbVU9rXgVMTfjAUb3DU5kUWFg/iypmeF4ZcPlpiq0xqLW0ZF/PY7GCMuSKFLZ6QxlxsTcssLK/Z47OCNT3gfbz+CLKg2ad7io9J2/9Ufb6K/xu01209NLMyHi9uOj89tIGa09Jl1BDZ28AI7PjIfksBhtMel82IkMWa1G4NAadbdPMzQUQpihQUYuFWngDVZbquWZXc0G9YtofIRXHOwLzdtYA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8PR12MB9358.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(56012099006)(261022115727099003)(261026135527099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026130827099003)(261022113327099003)(261021135927099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021133027099003)(261021130227099003)(18002099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dt03BAfDGflZpyBA8dqU1C7nGiLWCl+0w1TpUSuUNgqPCQQhzkfJMhjGOiNE?=
 =?us-ascii?Q?G38qV0mCQDPpNXN+0Fsre+EimGlFxhHhdHE2XihsDUM4W6uIH7WCxrlV87Pv?=
 =?us-ascii?Q?4Kw+w1C9xk6FnrOsZAd0IP+/zRiV6lLCyIo8sBHyaUlf1p4u/uK3UTf3z+l8?=
 =?us-ascii?Q?MyUBPxGbIu0ooBd89Z41iAprttAE/kuFVcGFrddCVNQmHTMtcT4zk4HyKnhM?=
 =?us-ascii?Q?I9Rv9w+S/LCgNsjI1lxNLWSR7+0u7+XeQWw8+1L5Uve/7QBdQc4ggorXmrmz?=
 =?us-ascii?Q?KvOD6yRGT3iQBB0pfCzrhhyOz9LHIY2/cY/IRm/P+yr9Sc4WJ/BUeKkHKgNw?=
 =?us-ascii?Q?MqKWtusKDn+0NKlUXQCvVimW0k/3E66MuLEc7rmnNyZogGXdkYoV5mKRmItf?=
 =?us-ascii?Q?IWZIYhbY6n+3ykGt1Eow5cppBCDRODRd91MRYHlH19y+gVBU3S9Oj1eawhzN?=
 =?us-ascii?Q?WuzDVM7F5lPfAhXZfGzL/VQZP0X4s1A+B0HxI2rY6lPlXEL2oxziEbVGwIjl?=
 =?us-ascii?Q?h6zNag87D1K3iM4lfKvar9Jn0l/FkDz12xA9ZFY86wPUkGobE7X8xJt2ks2t?=
 =?us-ascii?Q?SvPmnpHIRmhPPCRRKV6wLFZt5xmblt3pvo4qg1IYW4nS+n6F41e6Htdi7yfO?=
 =?us-ascii?Q?6QjRbByp7VhkHTHuoJJgqlpCws4CEP0M0nJ4XDvZfNtrPeMZAODPQZTYoZDM?=
 =?us-ascii?Q?f8bt06gP/ENxKbFbmOeI7nG3AZsjrYVGkOPSZlYL2jM/9bPGXhAh2xNuR0Us?=
 =?us-ascii?Q?Z0j672oce6MB8lglsckOY6u9F6LDXGKQph+MUO/TZTl04Cx84HSNY+/9J0au?=
 =?us-ascii?Q?iiBZI5ctw6XDHmOnB64HYXD/ra11K+K7JniWFrAxp+nVrZyS8wCLS4E6XNGD?=
 =?us-ascii?Q?AqvAsOJn4vdkyYi0KJd0Q9DL7rHiGmvNHAWBiox6BiNGNRu+nUt2vvHZmUNC?=
 =?us-ascii?Q?Pm/yobBRJShxo1acdSshy84HhUSgYvEb5hBBk5g/3UvNl82XC436kb89xZ/p?=
 =?us-ascii?Q?91tluGB+UtLzb/SWkJaE01IB1MaOMbnkzFEcCHl6+ZJt3lWsXZXIh1VYDeCh?=
 =?us-ascii?Q?I1hZccC7lC0t2/8AiFa5TmCebY6Qvy6pS/2rOAX9/KZxbJr4MYjZ5KQA3RHW?=
 =?us-ascii?Q?6Gh1ncdzuIa6xtvoa3UsnP2bftTjETyoHMToXkXQibzdQhjM2eCdJwqUQj9G?=
 =?us-ascii?Q?MVk6jth2X/ao0V0GUnYF6KSzH8sinbrVWPEcxdFYi5q7uTn9z13qM5t8PR5l?=
 =?us-ascii?Q?8NfysyZyJtfdg9EvbIglgei77Xb/cnjjF3Zo9jZeUNQozrBS6u3CNLexb9Q0?=
 =?us-ascii?Q?m8rrk3ZtN4svhgkP7QB2/dwTQrHvHgApXQMwmMqAKbGoxrRWQun3gT7qEDh4?=
 =?us-ascii?Q?wIIdKlQin6OZVtJmhg7demTxi450gSdaEvryoKk6S4SD1QhZrF/oLIPSnsJD?=
 =?us-ascii?Q?seoQWQ6Ot0juAjiCaPv1PqA4NO6RFE5N4Js+3kIsbwQWSKXGhuUL5jfHNgee?=
 =?us-ascii?Q?4+oS5G3HTw08f9frO1rUZQ698ToGaB0gNyEIe6xxhMjjmczNiI3HvMwKiP39?=
 =?us-ascii?Q?LyD5TM4EPIqOjHdeySTMJv7Yxc3NlKpx/c3OfcMcUH8fMinCTmnRd5vt1Tyr?=
 =?us-ascii?Q?xSP4i/CGBTc9h7+KxAoCduQGZvBDdpTRhUEORa7BAkmbBX7kSaBgQPH9XcCM?=
 =?us-ascii?Q?Gp65xnHs5KTZgAPzHYzEYqxmaXsbyoX/f500tcnyfQ6fXE2Ik8+rE+acbhpY?=
 =?us-ascii?Q?lYrOk/1bzw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f32664a9-e5e2-46be-0d29-08df55cf3d39
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9358.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:34:28.6924 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FFfgoIImdS2/FQasEalO8y86cFeWO7E3pXK9knm/UzIngCsVCOMJq+i9Xa9dvsKtE8hI0d3hEZBy/To0PqRufQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7850
Received-SPF: pass client-ip=2a01:111:f403:c001::2;
 envelope-from=kevinhuan@nvidia.com;
 helo=SJ2PR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Set Feature header encodes Flags and Offset in little-endian
byte order. On big-endian hosts, native-endian reads misinterpret
multipart transfer actions as Full Data Transfer and produce a
byte-swapped offset for bounds checks and copies.

Load Flags and Offset once from the packed header with ldl_le_p()
and lduw_le_p(), respectively. Use the decoded flags for the transfer
action and the Data Saved Across Reset bit, and the decoded offset
for transfer state, bounds checks, and copy destinations.

Fixes: d80378943a6b ("hw/cxl/cxl-mailbox-utils: Add support for feature commands (8.2.9.6)")
AI-used-for: code
Signed-off-by: Kevin Huang <kevinhuan@nvidia.com>
---
 hw/cxl/cxl-mailbox-utils.c | 43 ++++++++++++++++++++------------------
 1 file changed, 23 insertions(+), 20 deletions(-)

diff --git a/hw/cxl/cxl-mailbox-utils.c b/hw/cxl/cxl-mailbox-utils.c
index cbd6ebf9fea..3c69b647a15 100644
--- a/hw/cxl/cxl-mailbox-utils.c
+++ b/hw/cxl/cxl-mailbox-utils.c
@@ -1712,6 +1712,8 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
 {
     CXLSetFeatureInHeader *hdr = (void *)payload_in;
     CXLSetFeatureInfo *set_feat_info;
+    uint32_t flags;
+    uint16_t offset;
     uint16_t bytes_to_copy = 0;
     uint8_t data_transfer_flag;
     CXLType3Dev *ct3d;
@@ -1726,25 +1728,26 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
     }
     ct3d = CXL_TYPE3(cci->d);
     set_feat_info = &ct3d->set_feat_info;
+    flags = ldl_le_p(&hdr->flags);
+    offset = lduw_le_p(&hdr->offset);
 
     if (!qemu_uuid_is_null(&set_feat_info->uuid) &&
         !qemu_uuid_is_equal(&hdr->uuid, &set_feat_info->uuid)) {
         return CXL_MBOX_FEATURE_TRANSFER_IN_PROGRESS;
     }
-    if (hdr->flags & CXL_SET_FEAT_DATA_SAVED_ACROSS_RESET) {
+    if (flags & CXL_SET_FEAT_DATA_SAVED_ACROSS_RESET) {
         set_feat_info->data_saved_across_reset = true;
     } else {
         set_feat_info->data_saved_across_reset = false;
     }
 
-    data_transfer_flag =
-              hdr->flags & CXL_SET_FEATURE_FLAG_DATA_TRANSFER_MASK;
+    data_transfer_flag = flags & CXL_SET_FEATURE_FLAG_DATA_TRANSFER_MASK;
     if (data_transfer_flag == CXL_SET_FEATURE_FLAG_INITIATE_DATA_TRANSFER) {
         set_feat_info->uuid = hdr->uuid;
         set_feat_info->data_size = 0;
     }
     set_feat_info->data_transfer_flag = data_transfer_flag;
-    set_feat_info->data_offset = hdr->offset;
+    set_feat_info->data_offset = offset;
     bytes_to_copy = len_in - sizeof(CXLSetFeatureInHeader);
 
     if (bytes_to_copy == 0) {
@@ -1760,11 +1763,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->patrol_scrub_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->patrol_scrub_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->patrol_scrub_wr_attrs + offset,
                ps_write_attrs,
                bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
@@ -1787,11 +1790,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->ecs_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->ecs_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->ecs_wr_attrs + offset,
                ecs_write_attrs,
                bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
@@ -1813,11 +1816,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->soft_ppr_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->soft_ppr_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->soft_ppr_wr_attrs + offset,
                sppr_write_attrs, bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
 
@@ -1836,11 +1839,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->hard_ppr_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->hard_ppr_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->hard_ppr_wr_attrs + offset,
                hppr_write_attrs, bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
 
@@ -1859,11 +1862,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->cacheline_sparing_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->cacheline_sparing_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->cacheline_sparing_wr_attrs + offset,
                mem_sparing_write_attrs, bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
 
@@ -1881,11 +1884,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->row_sparing_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->row_sparing_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->row_sparing_wr_attrs + offset,
                mem_sparing_write_attrs, bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
 
@@ -1903,11 +1906,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->bank_sparing_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->bank_sparing_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->bank_sparing_wr_attrs + offset,
                mem_sparing_write_attrs, bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
 
@@ -1925,11 +1928,11 @@ static CXLRetCode cmd_features_set_feature(const struct cxl_cmd *cmd,
             return CXL_MBOX_UNSUPPORTED;
         }
 
-        if ((uint32_t)hdr->offset + bytes_to_copy >
+        if ((uint32_t)offset + bytes_to_copy >
             sizeof(ct3d->rank_sparing_wr_attrs)) {
             return CXL_MBOX_INVALID_PAYLOAD_LENGTH;
         }
-        memcpy((uint8_t *)&ct3d->rank_sparing_wr_attrs + hdr->offset,
+        memcpy((uint8_t *)&ct3d->rank_sparing_wr_attrs + offset,
                mem_sparing_write_attrs, bytes_to_copy);
         set_feat_info->data_size += bytes_to_copy;
 
-- 
2.50.1 (Apple Git-155)


