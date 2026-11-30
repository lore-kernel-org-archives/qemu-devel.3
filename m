Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33908606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=UpZmk8NX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY8IU-0000HR-Gt; Mon, 30 Nov 2026 15:48:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xY8IS-0000G8-Kq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:48:25 -0500
Received: from ci-2003f-snip6-7.eps.apple.com ([2a01:b747:3005:200::3c]
 helo=outbound.ci.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xY8IO-000473-8f
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:48:24 -0500
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-central-1k-100-percent-11 (Postfix) with ESMTPS id
 966C418000C1; Mon, 30 Nov 2026 20:48:15 +0000 (UTC)
X-ICL-RepId: 01a22e37-2465-7299-ac75-1c74cbb73e43
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796071697; x=1827607697;
 bh=HvyoQriQEixR0r641YkkF3Q0m7iSo0ORgG70AlQ1YCk=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=UpZmk8NXRpLwNy3GhbWfq8AB3kHK1lMzBBJeid5eHsQvfx+xm7x5g0Hc+bV/J4Gdqy7C6QMrJpDpqIaMUIcyz9if/6waTrrxV2mmI1ZVipwHk2gjqepdd0G5hWXtc+aVLJAUlKdiX300L8V/Uacv/Vn/th6QpK+wV5VUhRQII3vXVuVHis/GzVLuNgrp4AwGRiUe17kwW1OJ+63fprVy24KhlClm8SuwfQ1lVdwzG91ClAGPngBEn4ZzLezGJvzZafYcImmBjx6qFfaf9ITPJAZGFOOOmqCMBZIcukt43/zg5eqvI9tAZSV2qqUAItOcLeqhJ64EV6KJMj1p+CQqJw==
mail-alias-created-date: 1752046281608
Received: from localhost.localdomain (unknown [17.57.156.36])
 by p00-icloudmta-asmtp-us-central-1k-100-percent-11 (Postfix) with ESMTPSA id
 61E8118002F2; Mon, 30 Nov 2026 20:48:14 +0000 (UTC)
From: Mohamed Mediouni <mohamed@unpredictable.fr>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH] hw/intc: gicv2m: disable KVM integration when not using KVM
Date: Mon, 30 Nov 2026 21:48:11 +0100
Message-ID: <20261130204811.60370-1-mohamed@unpredictable.fr>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Info-Out: v=2.4 cv=crsOAF4i c=1 sm=1 tr=0 ts=6b0de10f
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=HxOO8S7qDNDRVQTpMkN7:22 a=y_sQRuLYfanAyLy2Fkar:22 a=p0WdMEafAAAA:8
 a=KKAkSRfTAAAA:8 a=BEwsS9CMkYWyUqLp96QA:9 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MyBTYWx0ZWRfXwNunLdNzX5W+
 MQCylATJKOTiKSPqIZZV7QWY1zcob+TuUGTGeBkNJjALadgffg2cOyvUmdOX0acZCQDzaKE2F+1
 fDKlkRHUy4W+oLZB+pkjiv4MNUQGN7A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MyBTYWx0ZWRfX7sV3OyViAzLF
 TsjWwQtcjM5YM/WadZFWxQvPosrs6gQwnIxAsT6U+LCJoYcye3kL8SRdRYV7U8q4PI/2PoOXYWd
 /H7vGe3mQo9Z2RMGimKybWCdLfB2wiM3PXPkfFL6k7C/C8hQP3stYYfzTsxkKcNv52sqO5mnleB
 GzrIHwSRIHXtcFe4pM+ToLsVDcP5bbZpPM6bib9C19rwkOgyrvCNLLlM6UyjfDFWxenE6IWP2LP
 a+hfW2DFbr+cgmhI+CicGXpHc/g+QgOuzEZw+migXU1XfmcM3e4PwUpsdtIj0lfOBXspPxJeLii
 kYAArstXa6ZkeDvUaH2mm+nipQSo7nEM8isJDcq97L4w3mK0dQpfFumi2HpxlI=
X-Proofpoint-GUID: QVTFfipkfSRQpdxhXEuuRa2bc3AAGKqH
X-Proofpoint-ORIG-GUID: QVTFfipkfSRQpdxhXEuuRa2bc3AAGKqH
X-JNJ: AAAAAAABVqAfSTRuK3YgnJ6xt8D6yzVGRy04um27LNQaRatDWrxZDWtfFH/z3y2h27XTy9
 /JOjX6KpWDO4YqKRZLRX0TWNsOyxHQgviyp+l2ow1xzp8iVDKi1ldeIf+0UPVSZvH6bTd4
 e3msQyV2LRAdCUAApqxe3D7uilk2IBbQcMSzDSebJsmg2ndmr4VyEL7GPFHyud15TdylJ6
 douDYvpNk4422qdc2kpHPUuXBLxbq+MyRvev7IrMgTTpWcu9LX/vI8heHQVkg84412tg1h
 eH4SReyQrZs1hG1ZOp5g1dK1p1kZZOFQ5ytpl9HI0BNinHyRXhqBo6A/RE5z13gLqeIEe2
 N3RREa3P6GLmiJ0kOQRIouvIcwS1hr13JCyRGNcxyt5gltBEUSozpJX7wL1GL0R62gXbEk
 oNWIrPAuSWlXfHwYs33fyhGztTmHBBGm7pHACawrJ/wW0hizY4FYWbo8WB3bNbgweAY5Ie
 q9Ygx3lyB8aNkTVFHAy82mMg9yZ/UYorq9vJJ43JShtL5OLZIJhPJ3bBhewFl0cp+Q668q
 hhb6JEfKcVQYHPBUVV2VwCtuKDusmEEaIv2m8A30dnMai6YZlxLR1yI+CyhgMb+yIfLkHI
 t9H3RNMXilHWD/rMAdsgwepIRjXotTOp9+DwwY4aqumlUuQkuNRsjJI+nfe8ecKNbXI/xO
 B4ynDHOx92MFTSfQTXxJgwxQWZ3uDlvTIo0bqsB1QbNRBhBOOGfvjUCylzpCMQg/jWsaxE
 GcuyHkOTzDF8Tr5a695+fy/7fryXyFCAtZdcJTiI6RJ3Moti01ArppEEf+xL7FkGvrNnG7
 S5R3K73NzfXVXJtWH4gXfj23UTHiSF0mNzth6pNoAHhxh8dfuX00nqSAuJdBVxpbJmYccP
 ua/ak3Mu4GLu1S4NUxt9Qfg3BRNdpHRqa4Hp9g0U1KK8nJZozs3Tm8XmQHrEcnEIKJsmI8
 uA1Mqq77RSqSLF8OKQ7My0QEkrqfdhmzQrUtbMutTiDPVx6bURWWX6hm5/EbVvCZ5GF9r7
 ZNrbw+OsPmy7pqzKfeeuYyGihYw7NRUwDASM6lkytU25NJNkq3obY+pDElJQUyukvxdhq+
 aIsP3lrd35ezdE7xNyErfUELqR4ZRCk6V0K+akWdsO0IOWRTX18LmXH2203U44Svp1KGsm
 4d3rhVpz50z9Ac73+KWe01n26iwTfprZeE4k0xBSBlod7cZbp7+h3s3yH3rYDvfv4bZ1Lz
 rwuuF8wMXJTIGGD81y3y
Received-SPF: pass client-ip=2a01:b747:3005:200::3c;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.ci.icloud.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, SUBJECT_DRUG_GAP_L=1.561 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-22.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,SUBJECT_DRUG_GAP_L,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Fix an issue where KVM's irqfd code path used
despite KVM being disabled.

Fixes: 9718e4ae3 ("arm_gicv2m: set kvm_gsi_direct_mapping and kvm_msi_via_irqfd_allowed")
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5022
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/intc/arm_gicv2m.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/hw/intc/arm_gicv2m.c b/hw/intc/arm_gicv2m.c
index b343e17ca5..c05ab7860a 100644
--- a/hw/intc/arm_gicv2m.c
+++ b/hw/intc/arm_gicv2m.c
@@ -156,8 +156,10 @@ static void gicv2m_realize(DeviceState *dev, Error **errp)
     }
 
     msi_nonbroken = true;
-    kvm_gsi_direct_mapping = true;
-    kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
+    if (kvm_enabled()) {
+        kvm_gsi_direct_mapping = true;
+        kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
+    }
 }
 
 static void gicv2m_init(Object *obj)
-- 
2.54.0 (Apple Git-157)


