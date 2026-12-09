Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42234606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 02:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u/R7K7Br
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb7I7-0003QI-HM; Tue, 08 Dec 2026 21:20:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HK-00032Y-St
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:35 -0500
Received: from mail-southcentralusazlp170110003.outbound.protection.outlook.com
 ([2a01:111:f403:c10d::3] helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Honglei1.Huang@amd.com>)
 id 1xb7HI-0006i2-OQ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 21:19:34 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nVQFVBvJwZxv1TFEToevXEKFYnLgZ4i1sECazDxGXfTr3b/f+eP+TOu2//77SgtkXjKzDHx7GG6uoRX1cwxV82dWcPoQNhV0FOud6C4O3pA0pDiV6KBQw5GfYlW8dqfNIWtPiBKIuQBsnWuU6xgDNZJGN2Fv+QjPQ9ml9zYqqZfO6Wqf3MYjtTUhD92hem37XJAoehlwvylfjOd8UA0Ph3Kw493mQXrkkVdw/VIzVjUtqeMh3eNT1QON7qYKET9MuQh/gmZX4VjarBGvOAg3eGEwvbc3iZhie8GcuvqO38xZLbEzrDAWfqgrkmlZJsscvqcK018wKw85WWC8P+lfeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YTKyS+55LHawwPzoLuGC17D9Zd6TLxkwmXGygO1cZPI=;
 b=uptiLtb2scI7giv7yf8tgM2q/vfGqR3LJOrATO/rIQ7Kzw0gZt4zHGY4FQS9zsk9ZbIhXnrQx5UVx0NHCmpDMZsw+h2Nby/DYnxBqVQIlqPREf9369WvnV31vFOmCGqBaNTpIUuN7COkZIRwzTfk1LQ9XKAR8oNyXuBn7lfsz3fdUgEpul57nPA2pEVMJl5wRcCYrMfPzUWWQdj7ADgc78VDgJyXC3OKpODjwVlMCu0tkd50x3GKl7+b/WXpGkaJtZV8GjtBsNkrShU/RGV7SJU91lFpZyld1UUOZmUjQliSjn/97Lb5kgcYvhBKOmbccbcNuCz8Yx+4erWuEhYsoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YTKyS+55LHawwPzoLuGC17D9Zd6TLxkwmXGygO1cZPI=;
 b=u/R7K7BrM18vrdl4kEuSA0kjkPkKZFGkBsp/ho4GQ2clgoFkbfAluBWR03U7BVhuJA/jgOS+TEo7gjP5QGGjkDqhcrjd4PPIcvKukKopEnJ8DuxTHgsZepwupl3VaQ9UyL4UKg8DpXUQRE3lQy0ch+ZhpDr/gaenDu0oWK1pbiQ=
Received: from CY8PR10CA0009.namprd10.prod.outlook.com (2603:10b6:930:4f::20)
 by DM4PR12MB6589.namprd12.prod.outlook.com (2603:10b6:8:b4::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 02:19:25 +0000
Received: from CY5PEPF00000E84.namprd05.prod.outlook.com
 (2603:10b6:930:4f:cafe::52) by CY8PR10CA0009.outlook.office365.com
 (2603:10b6:930:4f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 02:19:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CY5PEPF00000E84.mail.protection.outlook.com (10.167.247.184) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 02:19:25 +0000
Received: from honglei-remote.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 20:19:22 -0600
From: Honglei Huang <honghuan@amd.com>
To: <alex.bennee@linaro.org>, <dmitry.osipenko@collabora.com>,
 <odaki@rsg.ci.i.u-tokyo.ac.jp>, <Ray.Huang@amd.com>
CC: <mst@redhat.com>, <cohuck@redhat.com>, <pbonzini@redhat.com>,
 <qemu-devel@nongnu.org>, <honghuan@amd.com>
Subject: [RFC PATCH v9 3/5] virtio-gpu: remove the artificial IOV mapping limit
Date: Wed, 9 Dec 2026 10:18:59 +0800
Message-ID: <20261209021901.2040375-4-honghuan@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209021901.2040375-1-honghuan@amd.com>
References: <20261209021901.2040375-1-honghuan@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E84:EE_|DM4PR12MB6589:EE_
X-MS-Office365-Filtering-Correlation-Id: a0b8f861-0794-4b28-eebc-08df559ad86c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|10067099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261009223027099003|261021121427099003|261028144727099003|261026121527099003|56012099006|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: kUFWMMjoYR1trmeNHoFBGonCS7NNNXLK1odZVQ4o0iLRtt7pmVoiTxose/yAB1hUqeaHnhUag/iHXXi1rJPYRDWIG0a9+PD6U1ifRuIwlDL4XCCMwbGgae9m2BOkwnLjS7X5vXdzfdhvq3JwPKssUXv3fGr++FNhQTDXPeklVuOx0XPiRGUWgaJEoJf9mL0LypwGcQ7jonUmNUouixe63aYsgcAQ7tfNb1Gm3dWpNohT6TR8ElWHzzbESW4p4qjPXEYeTLNZAEFr9sAew46qW4s4INPbdqrY1GmAHP6kWZnFvjrQEV1cfSCz5TYxK5xKZDQqcpgHmEiZ0HTMWaxSkKuG7RWx+goIuFeApOpGwkHWmf1khPromKa9AT/4Nbk5lh5+YZBclGA2MEk5MLk8QoA67MpG3TfW7SuEigrMC0E5N4d9gLLNsz6BK0zlqzQXDZ9EJB4/lmDxfXMD5QEeckshgePUw3D+YtW6NpgxXyR6Se7a8l9nDqwdaK+DM0ZBTTe9NeCs64J4laKmW+qt+Ve9QXQKCpCX+XX9n01XWLBdwpO5XnHZKfV1SBMBDLIUb0uQKyqpObcGsSWbtmdud6HXmX2z7hL+5HtTh7MX/tO6htYOgnFqzHRkA+wcvxPJ89SU4yxn8DnVNWuTbLA93X3+/n+cM2H/CZmpmlFRB6QI4C2w2f5ArC4NUVOVINzU6ift6/h8Rz+BOXYwMgaISQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:satlexmb07.amd.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(10067099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261009223027099003)(261021121427099003)(261028144727099003)(261026121527099003)(56012099006)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: P6fplNy9rM3x90CpL6HFGVvzyfSNG0OrgZooJOnrxK1ZiOlJFdGFt33k6CxxgdH3mHt81ruzfiiscF/4Jpg4a3s4szcilsrU5pVY6DyscKgHPiqsnI36ex60ttimHrBPfZXlS7lzXvipjdQzdovjMV3TZbU2OmZK8IbkfVUclU5mNqh++BILspZLv7BpiP6IbHDcXv8h42Bpg9a01ysQ1YpQrvEJB+CP9oNttE4PIyavLlOwNBaZdUCk+oE/fh6l4l7KbxxtZ+2Z2F+eugDnlXw6HmNM9ioRlIaTdOXup12SDqNMkRC3IlSHhe82+CtIz5oLju90y2GK68V7ShcDuYxWTrtEc1sJ45pj3MXqkeRaXAuADRANnqikMCSk9TCmmNvD3fXsA2pCXYtkKqEdM9MpZnbxjp9r1iTiiLwSGyLn8HxCr1GixeqyuFibdFfz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 02:19:25.3346 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0b8f861-0794-4b28-eebc-08df559ad86c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d; Ip=[165.204.84.17];
 Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CY5PEPF00000E84.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6589
Received-SPF: pass client-ip=2a01:111:f403:c10d::3;
 envelope-from=Honglei1.Huang@amd.com;
 helo=SN4PR0501CU005.outbound.protection.outlook.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

Userptr-backed blobs can require a very large number of
virtio_gpu_mem_entry elements when their pages are not contiguous. The
guest virtio-gpu frontend forwards that entry count and does not impose
the 16384-entry cap previously enforced by
virtio_gpu_create_mapping_iov().

Replace that QEMU-only limit with g_size_checked_mul(), which rejects
an entry count whose array size does not fit in size_t. Make the entry
loop counter unsigned like nr_entries so it cannot overflow either, and
print both with PRIu32. Keep the existing allocation, copy-size, and DMA
mapping checks.

Signed-off-by: Honglei Huang <honghuan@amd.com>
---
 hw/display/virtio-gpu.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/hw/display/virtio-gpu.c b/hw/display/virtio-gpu.c
index d248e50abcb..241f3cb8a27 100644
--- a/hw/display/virtio-gpu.c
+++ b/hw/display/virtio-gpu.c
@@ -988,16 +988,15 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
 {
     struct virtio_gpu_mem_entry *ents;
     size_t esize, s;
-    int e, v;
+    uint32_t e;
+    int v;
 
-    if (nr_entries > 16384) {
+    if (!g_size_checked_mul(&esize, sizeof(*ents), nr_entries)) {
         qemu_log_mask(LOG_GUEST_ERROR,
-                      "%s: nr_entries is too big (%d > 16384)\n",
+                      "%s: entry count is too large (%" PRIu32 ")\n",
                       __func__, nr_entries);
         return -1;
     }
-
-    esize = sizeof(*ents) * nr_entries;
     ents = g_try_malloc(esize);
     if (!ents && esize) {
         return -1;
@@ -1030,7 +1029,7 @@ int virtio_gpu_create_mapping_iov(VirtIOGPU *g,
                                  MEMTXATTRS_UNSPECIFIED);
             if (!map) {
                 qemu_log_mask(LOG_GUEST_ERROR, "%s: failed to map MMIO memory for"
-                              " element %d\n", __func__, e);
+                              " element %" PRIu32 "\n", __func__, e);
                 goto err;
             }
 
-- 
2.34.1


