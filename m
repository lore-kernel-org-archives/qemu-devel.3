Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B181C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=immunocore.com header.i=@immunocore.com header.a=rsa-sha256 header.s=selector1 header.b=d1ZOgUhT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ7eu-0003qN-8o; Thu, 03 Dec 2026 09:19:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Damien.Proctor@immunocore.com>)
 id 1xZ20a-0005Yz-4S
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:17:40 -0500
Received: from mail-uksouthazon11022125.outbound.protection.outlook.com
 ([52.101.96.125] helo=LO0P265CU003.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <Damien.Proctor@immunocore.com>)
 id 1xZ20Y-0005CS-4P
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 03:17:39 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sxw6DEhTYsKlRKJT//cM/aUrm9zktjQnmwDLwr8dFOO8raqRpJropxqTrAEC9xzFidd1kpMC/wQWPelDAKPxgBAiyQQmN6JoVE21oZ80XpxZn/oQgyrnywZkSlntNixCfsnJxh6tdWm9asmG54BQY18EEaL36mVeghlPkysGv9GcflwQnCm+htSKSPQd+jRHZeRgva1X1zP0b3hMNzb/eLVbJfA7dErbzUqnILpjn5tNT7o++WHQPlI7Hv2ae2sLuH0YNqtmymGW6Hy/3EPCn2s4PXgfe527i49USuukwo6KB5cgWgl7DKP58fs+6nHmK+wXgLmOG1jJdTLvABvg7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NNAs/WjXftSjnwn0TIPNKAMPcD6+TwSnoT+Jn189Ihc=;
 b=taFgMkDKGlL9kb9XVIInbjIZMYLtrRM/yjYNWRkhFU1Jc70O5pBPvNiFA8qe+HFrD6Dh6raCdXggIIwI45N24sjs7gPq3ttPBjkZME9xwaUGc7Bw6ZLBkP/a99w0kiVXuFp7R9KMmFltmGHsnF5KgRoNK/06LO2xA55EZbB0N2bpYN5/bejtIIy66v6SV0LpTMUCwH+FY8uDaaNtqVVTe/W2hNa1ksc4akd4QVOhqPUNHz1NUVcTRB1CYhJkxg+Pn5JQilw/vg8KZgTnyTvy41enogiudcJIpJfFVYOE3JlouME3VL27Bmtk+umvSGUKCrBrGFSRUwpRGOBZYBGQsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.240.241.94) smtp.rcpttodomain=nongnu.org smtp.mailfrom=immunocore.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=immunocore.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=immunocore.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NNAs/WjXftSjnwn0TIPNKAMPcD6+TwSnoT+Jn189Ihc=;
 b=d1ZOgUhTuj30YHS6YlzkjN9lFFnw0gV4WoouHAHFNQJQotox8Wzn15YVecvr4ffF49yevZhdWtz01ISGDW04aKevgc9IvwVK4JABlGULm2aq76+71qjwGp8heCtUZgdpY0wPZao6y0NJsDJJnSyolSBKa0IsBvctY38m4oHMyzdSQljfuea3btXxdbKPwnfhP/ln5QWjdYZWPQQBpW0MnUUASV29W1VputspMvSwSZe7Q16s3eLbhw/UZhUIzX9xQdEo1OBywo7LtxekBAruWL8KNaTEfMWa07g2zf6k3zCymze+7HMRt3dX7OxqvxMTvLMF9qHJnU+RRayDvjt4PA==
Received: from LO4P123CA0698.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:37b::11)
 by CWXP265MB5034.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:199::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 08:12:31 +0000
Received: from LN2PEPF0001F492.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37b:cafe::40) by LO4P123CA0698.outlook.office365.com
 (2603:10a6:600:37b::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 08:12:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.240.241.94)
 smtp.mailfrom=immunocore.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=immunocore.com;
Received-SPF: Pass (protection.outlook.com: domain of immunocore.com
 designates 193.240.241.94 as permitted sender)
 receiver=protection.outlook.com; client-ip=193.240.241.94;
 helo=exchange.immunocore.com; pr=C
Received: from exchange.immunocore.com (193.240.241.94) by
 LN2PEPF0001F492.mail.protection.outlook.com (10.167.240.55) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 08:12:31 +0000
Received: from mep-linx43.ad.immunocore.com ([10.12.122.43]) by
 exchange.immunocore.com with Microsoft SMTPSVC(10.0.17763.1697); 
 Thu, 3 Dec 2026 08:12:30 +0000
Received: by mep-linx43.ad.immunocore.com (Postfix, from userid 756021649)
 id B10802C0F9E; Thu, 03 Dec 2026 08:12:30 +0000 (GMT)
From: Damien Proctor <damien.proctor@immunocore.com>
To: marcandre.lureau@redhat.com
Cc: amit@kernel.org, lvivier@redhat.com, mst@redhat.com, pbonzini@redhat.com, 
 qemu-devel@nongnu.org, stefanha@redhat.com
Subject: Re: [PATCH v3] hw/char/virtio-serial: return throttled descriptor on
 port close
In-Reply-To: <20261124073857.3582931-2-marcandre.lureau@redhat.com>
References: <20261124073857.3582931-2-marcandre.lureau@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-Id: <20261203081230.B10802C0F9E@mep-linx43.ad.immunocore.com>
Date: Thu, 03 Dec 2026 08:12:30 +0000 (GMT)
X-OriginalArrivalTime: 03 Dec 2026 08:12:30.0988 (UTC)
 FILETIME=[0B0FECC0:01DD82FE]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LN2PEPF0001F492:EE_|CWXP265MB5034:EE_
X-MS-Office365-Filtering-Correlation-Id: fda84507-2fa4-4c3e-f67e-08df51152d8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 5jg+8C7xEHCl0eCRcYVz4TGxi71q/YpIWxryAUmPmc+JZv9u7BaXkhvNb+058xSngy8GrMxFIk2bViCkYq6a7GOSGnZCfCPMqOEdBk5niIrLX1oFhYC4vP9gUw2t4MT0h3vC0dEPpEtUpVFSqym6/Yj2RLwtWbbMwW2w8+OFNJ6fj/xW1JrBPlm5L7m/YLWEb5S4lTRzv02xBPacRdvmApazMV4zAZgW4cwy9CQ8WOv5LqeFapBL+V6443E7rB6cOsCsg64OwH4LuXUq4eIKuSncxDICh0R7D1JqeMUoX0vIDZY3X8OEJkfDr9jfp1wwK0hk0okArUykfprzll5XHmxARkU6aPfoBSfY5cv/L68+HzuX6eowcsObAVsKZAZF/nRlFyXnPwHUnFaaa+omrsDup9GX/0Zh4r22e0EMrVqYk14P8OUqRZzjizN16/0qJEgw8mxfuk1cXzgTJMEi5X59cbgFY1w8q5wI5YOsPxxWSNrxPdWJSAv1BV6W83qM6AL1JEnJO0pgQSuULl3VZ0NDQfcZwfHehmH97Ys/tOuTn7F2UBF+H14cMiBqPGLJpdCxZaF4CYG496gyD+scPGnOVXZBAG7F98UbT2vUx69GXBNQewD7lE18ZlCVY4sVrQLSo0nVkBG6sdo7pBdMzQ==
X-Forefront-Antispam-Report: CIP:193.240.241.94; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:exchange.immunocore.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9D1sebUgQCdTa9jLmCXQYuau41DdOR4dr0ul0Ka2bNt7LMhq+5rWsUhEurGK87IPF9cC08/XBVBx4BMby2L/xegWHIOnf1he++bFZH0HpLV7dY0kN/8DpuemAXr0uVCQpjOVc55p4Vv6I9JzsOkNY8sn0j3fIBcNwKzXlufYwTsuuGwfcEMAWShO8oHd3D5c8P2YFxNih/S+MZoLpWJ+z8heNkGu1SYP8VbQK/vUKFsl37S8WcvlkcxLcTHXhja4BOC16a6QzdWrGr1UQZjlOCQF8WJVvvceMrxoWOsWRZqw8ksDmPL9Xpb5z8rqI4PxYd0GzDNnKbL+cj/ATOS9mF3c7CM/djS9s9eUQ759aUAptSZgWNM4TKb8s6Sw8dR9zfzJBqN46GtSFOnZd54wR5m0DaWK2t5hOiNUjY3BOMtAFD1VptRnsmVxSr8GOdHU
X-OriginatorOrg: immunocore.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:12:31.0070 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fda84507-2fa4-4c3e-f67e-08df51152d8b
X-MS-Exchange-CrossTenant-Id: 13744ab3-1746-4687-8e02-63c9fc99c9f9
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=13744ab3-1746-4687-8e02-63c9fc99c9f9; Ip=[193.240.241.94];
 Helo=[exchange.immunocore.com]
X-MS-Exchange-CrossTenant-AuthSource: LN2PEPF0001F492.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWXP265MB5034
Received-SPF: pass client-ip=52.101.96.125;
 envelope-from=Damien.Proctor@immunocore.com;
 helo=LO0P265CU003.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:19:14 -0500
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marc-André,

Thank you for this. We hit the bug in production: Windows guests whose
qemu-ga stops answering until the guest is rebooted. On 12 such guests the
port's output queue shows last_avail_idx one ahead of used_idx with inuse 0.

I tested v3 applied to 11.0.3 (release tarball, q35; Windows runs under
KVM, Fedora runs under TCG), against unmodified 11.0.3:

Windows Server 2025, virtio-win 0.1.266 (vioserial 100.100.104.26600,
qemu-ga 108.0.2):

  A. client sends 300 guest-info, never reads, closes after 8 s
     unmodified: descriptor not returned, qemu-ga never answers again
     v3:         5 runs, descriptor returned on close, qemu-ga answers
  B. client sends guest-sync-delimited + guest-ping, closes 0 to 10 ms later
     unmodified: descriptor lost at 0.5 ms within 200 tries, qemu-ga dead
     v3:         4200 tries, nothing lost, qemu-ga answers

Fedora 45 (qemu-ga 11.1.2, kernel 7.2.11):

  A, repeated
     unmodified: one descriptor lost per run; qemu-ga stops at the 128th
     v3:         140 runs, nothing lost, qemu-ga answers throughout

Tested-by: Damien Proctor <damien.proctor@immunocore.com>

One case v3 does not cover: remove_port() has the same
discard_throttle_data() + discard_vq_data() sequence as
virtio_serial_close(). With v3, device_del of the virtserialport while it
is throttled (same client as in A, still connected and not reading) still
loses the descriptor, 3 times out of 3 on the Fedora guest:
last_avail_idx - used_idx grows by one per unplug, inuse 0. The Windows
guest loses it too (2 of 2), although there qemu-ga comes back once the
port is added again.

As a local experiment only, I built v3 with remove_port() also calling
return_throttle_data() instead of discard_throttle_data(). With that the
unplug case no longer loses the descriptor on the Fedora guest (3 of 3).

To observe: "info virtio-queue-status <virtio-serial backend> <ovq>".

For what it is worth, the 2021 patch for this
(https://lore.kernel.org/qemu-devel/YQfCKVCuMADQG6k1@stefanha-x1.localdomain/T/)
also passes A and B here, and the unplug case, since it changes
discard_throttle_data() itself.

Disclosure: an AI assistant (Claude Code) was used to investigate this, to
write the test clients and to run the tests above on my machines, and it
helped draft this mail. No code is being proposed.

Thanks,
Damien

