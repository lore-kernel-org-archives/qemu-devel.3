Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB02606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 03:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GTOJQdym
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xamLq-00088i-0Q; Mon, 07 Dec 2026 22:58:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLO-00080g-Vz; Mon, 07 Dec 2026 22:58:23 -0500
Received: from canpmsgout11.his.huawei.com ([113.46.200.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xamLK-0002A8-4O; Mon, 07 Dec 2026 22:58:22 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=oV9KVY+XO7OlDEj0N48X6bPjJXEVUcmjCSOiVyb2Eko=;
 b=GTOJQdymNTiSCvd8lMgGFkKFtA4o5kv444lQwlFf1YoCW2qE6rKaXuL6rIu+J11ttDKR6cYnS
 cdKq54JQ2weucCJ51HrYwriSKBtsu+Eu4uEU3BFl54jCnmq3hLI7pwBabJd/2IIlV5OJx2orD2E
 1o4nNSmnAJHekT2hSwh4YR0=
Received: from mail.maildlp.com (unknown [172.19.163.163])
 by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jk4sR6BTMzKm4h;
 Tue,  8 Dec 2026 11:56:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 7A87F40563;
 Tue,  8 Dec 2026 11:58:12 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 11:58:11 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>, <jic23@kernel.org>
Subject: [PATCH v2 06/29] tests/data/acpi: Update PPTT expected tables for
 revision 3
Date: Tue, 8 Dec 2026 11:57:50 +0800
Message-ID: <20261208035813.3983305-7-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208035813.3983305-1-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.226;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout11.his.huawei.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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

 [000h 0000   4]                    Signature : "PPTT"
-[004h 0004   4]                 Table Length : 00000204
-[008h 0008   1]                     Revision : 02
-[009h 0009   1]                     Checksum : B8
+[004h 0004   4]                 Table Length : 0000021C
+[008h 0008   1]                     Revision : 03
+[009h 0009   1]                     Checksum : 4D

 [04Ch 0076   1]                Subtable Type : 01 [Cache Type]
-[04Dh 0077   1]                       Length : 18
+[04Dh 0077   1]                       Length : 1C
 [04Eh 0078   2]                     Reserved : 0000
-[050h 0080   4]        Flags (decoded below) : 0000007F
+[050h 0080   4]        Flags (decoded below) : 000000FF
                                   Size valid : 1
                         Number of Sets valid : 1
                          Associativity valid : 1
                        Allocation Type valid : 1
                             Cache Type valid : 1
                           Write Policy valid : 1
                              Line Size valid : 1
 ...
 [062h 0098   2]                    Line Size : 0040

The other four tables (aarch64 virt PPTT and PPTT.acpihmatvirt,
loongarch64 virt PPTT and PPTT.topology) describe no caches, so only
the revision field and the resulting checksum change.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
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
index 4f9472c5f728f3068d1054d5042b85190bdb88da..f5f07b87c3777106e74f380de7941e1c01fc3447 100644
GIT binary patch
literal 540
zcmZvXI}XAy5JV>*2o(g0GDQlGKtUNL4F!luq~Hh?93lk;$DrUC6gdjVpo1A>2S;LM
z%e!y9_D)?lO%?*tuH09fLtY;1DrW=$l<UL-nCtYzvZcp@40!i-4orY_R*;0D)3(xE
zvk*rGivR<yGYC;)v;cfFC0cVUI4UmOCl#DQ+D*9&vMKY2t95$J__56O`b@nqZvA7z
z_KHOoxp}{3-usL_pDR7u{(Q!sPos6zc}G5}4ScFq|DT!EDy+||au;^4J6ZgPjXWlw
S>h0TY?~`Ec-II5*#Ig@|86g1x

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


