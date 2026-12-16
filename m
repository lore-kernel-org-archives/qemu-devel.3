Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8375E606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=pvSFEUJq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjS3-0006ub-4w; Wed, 16 Dec 2026 02:29:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS0-0006t8-BE; Wed, 16 Dec 2026 02:29:24 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRx-0002d1-DO; Wed, 16 Dec 2026 02:29:23 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=lwO3wBVa44pvGfwY8XvzzKf68RfiXyOl1flUY5Ck1sk=;
 b=pvSFEUJqndJolkmYQH06Ekgr8NCBF2i6HIFWZg+l3r0ihQn4uqb7NQI5LyMkOGqXio4KYNDEF
 310Ee/OoCax9sc8t3sZLiliSTG+aGtIvlm7Bfa8UVhdkDucfID+JarH9Dsp9Onlm1muINhaJ6x0
 SSiGIQ2/e6W5I7q6YM4aCBY=
Received: from mail.maildlp.com (unknown [172.19.162.92])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jq59953hVzKm5k;
 Wed, 16 Dec 2026 15:27:41 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 6588340565;
 Wed, 16 Dec 2026 15:29:15 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:14 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 06/31] tests/data/acpi: Update PPTT expected tables for
 revision 3
Date: Wed, 16 Dec 2026 15:28:52 +0800
Message-ID: <20261216072917.1129052-7-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Regenerate the expected PPTT tables after the PPTT revision 3 and
Cache ID changes.

The aarch64 virt PPTT.topology table moves to revision 3 and each
cache structure grows by the 4-byte Cache ID field, so the table
grows by 24 bytes.  The disassembled diff (abridged):

 [000h 0000 004h]                   Signature : "PPTT"
-[004h 0004 004h]                Table Length : 00000204
-[008h 0008 001h]                    Revision : 02
-[009h 0009 001h]                    Checksum : B8
+[004h 0004 004h]                Table Length : 0000021C
+[008h 0008 001h]                    Revision : 03
+[009h 0009 001h]                    Checksum : 4D

 [04Ch 0076 001h]               Subtable Type : 01 [Cache Type]
-[04Dh 0077 001h]                      Length : 18
+[04Dh 0077 001h]                      Length : 1C
 [04Eh 0078 002h]                    Reserved : 0000
-[050h 0080 004h]       Flags (decoded below) : 0000007F
+[050h 0080 004h]       Flags (decoded below) : 000000FF
                                   Size valid : 1
                         Number of Sets valid : 1
                          Associativity valid : 1
                        Allocation Type valid : 1
                             Cache Type valid : 1
                           Write Policy valid : 1
                              Line Size valid : 1
+                             Cache ID valid : 1
 ...
 [062h 0098 002h]                   Line Size : 0040
+[064h 0100 004h]                    Cache ID : 00000004

The other four tables (aarch64 virt PPTT and PPTT.acpihmatvirt,
loongarch64 virt PPTT and PPTT.topology) describe no caches, so only
the revision field and the resulting checksum change.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v3:
- Regenerate with the new Cache ID encoding: the first CPU of the
  topology container in the high bits, cache level and an
  instruction-cache flag in the low bits.
---
 tests/data/acpi/aarch64/virt/PPTT              | Bin 96 -> 96 bytes
 tests/data/acpi/aarch64/virt/PPTT.acpihmatvirt | Bin 176 -> 176 bytes
 tests/data/acpi/aarch64/virt/PPTT.topology     | Bin 516 -> 540 bytes
 tests/data/acpi/loongarch64/virt/PPTT          | Bin 96 -> 96 bytes
 tests/data/acpi/loongarch64/virt/PPTT.topology | Bin 196 -> 196 bytes
 tests/qtest/bios-tables-test-allowed-diff.h    |   5 -----
 6 files changed, 5 deletions(-)

diff --git a/tests/data/acpi/aarch64/virt/PPTT b/tests/data/acpi/aarch64/virt/PPTT
index 15598a9b8a3cc0cdd50bc1f77c73ae0ba728a272..cafd4ee23cb4579234b36bc1b06d1380ac8fafea 100644
GIT binary patch
delta 16
XcmYdD;0g!`2}xjJU|?38$Q1?vAru3R

delta 16
XcmYdD;0g!`2}xjJU|>?8$Q1?vArk|Q

diff --git a/tests/data/acpi/aarch64/virt/PPTT.acpihmatvirt b/tests/data/acpi/aarch64/virt/PPTT.acpihmatvirt
index 7b613ddaf4b8cfa13821aa2e835d290077221897..8d560405bc7c557867efa32fef5b579f5709d729 100644
GIT binary patch
delta 18
ZcmdnMxPg%?ARr`U0|NsCGtWe>WdJX(1hoJF

delta 18
ZcmdnMxPg%?ARr`U0|NsC6YoT>WdJX&1hoJF

diff --git a/tests/data/acpi/aarch64/virt/PPTT.topology b/tests/data/acpi/aarch64/virt/PPTT.topology
index 4f9472c5f728f3068d1054d5042b85190bdb88da..f6210d4ed21fa146a5f94891f5ffa7d6ecbef851 100644
GIT binary patch
literal 540
zcmZvXF%E)25Jf+NVx^c^T5RDFEG!9FSeQs6g-5XP5EK?(z}~`RSa1}NVW<DYF0RH2
zWd6L_*_~e$WjX5s;U(MV>z&E=MQ#`Y0BL1Rfr+vomd!mD%z#%{8(;_|;}j8@>uuDp
znh#N!f=_?<Y60#OrwA#*I}@g*G(+c4{0}O)gL+qK7i1&qyQ`Hw*7&i^&H7BUPyTwR
z2|Fv+?8EH5v<FP*bLI6Gy0rTE%zk^dK<hK7^nGen?;j}&71rlj+J)WgMi%{HeUHhf
SX1j4a`yd#2=j2^1w(Jd#nj!%J

literal 516
zcmZvXy$!-Z4255QAXNNF6ciL!P%r{zlr$7bL?T57U;qX{A_Gt|2qk4ohG7Wa3wP0p
z#END6^S#(Ein5GDAbe%Ve19@oRpf>i08p-oC9qKR&9aThf)#M<Y6DDw`7DLw2leXq
zLmd6_hCL38k`!1|$8txPaXnn=XBC{Q-b1-FvMKYYs}()g-e8&2`b^pnU2|HqTCvC?
zcf+qVz1z0>Vcoy2<qdlSw@IRz6_Zp2=W4%;a%XmzJ6SxyMjmt8PHwetg0c5b_lhN!
FeE|+Z9RUCU

diff --git a/tests/data/acpi/loongarch64/virt/PPTT b/tests/data/acpi/loongarch64/virt/PPTT
index 15598a9b8a3cc0cdd50bc1f77c73ae0ba728a272..cafd4ee23cb4579234b36bc1b06d1380ac8fafea 100644
GIT binary patch
delta 16
XcmYdD;0g!`2}xjJU|?38$Q1?vAru3R

delta 16
XcmYdD;0g!`2}xjJU|>?8$Q1?vArk|Q

diff --git a/tests/data/acpi/loongarch64/virt/PPTT.topology b/tests/data/acpi/loongarch64/virt/PPTT.topology
index 7fc92984694d2cac7bf867c7fea696e135f8c758..ad5351d62b19df4a84a6a73ace9a6de4238baf3a 100644
GIT binary patch
delta 18
ZcmX@Yc!ZHFARr{<2m=EHv*tvuT>vwZ1tI_d

delta 18
ZcmX@Yc!ZHFARr{<2m=EHlh#D8T>vwY1tI_d

diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
index 5c3ff47748..dfb8523c8b 100644
--- a/tests/qtest/bios-tables-test-allowed-diff.h
+++ b/tests/qtest/bios-tables-test-allowed-diff.h
@@ -1,6 +1 @@
 /* List of comma-separated changed AML files to ignore */
-"tests/data/acpi/aarch64/virt/PPTT",
-"tests/data/acpi/aarch64/virt/PPTT.acpihmatvirt",
-"tests/data/acpi/aarch64/virt/PPTT.topology",
-"tests/data/acpi/loongarch64/virt/PPTT",
-"tests/data/acpi/loongarch64/virt/PPTT.topology",
-- 
2.34.1


