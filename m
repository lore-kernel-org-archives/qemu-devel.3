Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91EC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=R8KwpjTH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSb-0007cv-UT; Wed, 16 Dec 2026 02:30:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjSA-00074p-1s; Wed, 16 Dec 2026 02:29:36 -0500
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS5-0003rL-5p; Wed, 16 Dec 2026 02:29:33 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=DcPh8pvogTlyc3zcBscMFK2RXMz21G4cNqD/tvYRVnY=;
 b=R8KwpjTH+79/NW9Fb6RZolL7FYtLQb4DEVmdVCSN4UIM7vMn6cJKfFCxaRWtVY3K+NTSGfxw6
 LqgHMAGaSz1RTPT5r8wyhO6dLejNo0umEgGrYAxzmNLfU7U9KREGa5c4HI7oqdVMrr/hL021uHW
 LL8E76k8KNZijdXsBJ7FXww=
Received: from mail.maildlp.com (unknown [172.19.163.163])
 by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jq59M6j8rz1K98h;
 Wed, 16 Dec 2026 15:27:51 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 378ED4057A;
 Wed, 16 Dec 2026 15:29:24 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:23 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 23/31] tests/data/acpi: Add MPAM expected tables
Date: Wed, 16 Dec 2026 15:29:09 +0800
Message-ID: <20261216072917.1129052-24-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.225;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout10.his.huawei.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the expected MPAM and PPTT tables for the aarch64 virt machine
with MPAM enabled.  The MPAM table covers the memory-side MSC and the
L2/L3 cache MSCs using the default MPAM cache topology.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v3:
- Regenerate with the new Cache ID encoding: the first CPU of the
  topology container in the high bits, cache level and an
  instruction-cache flag in the low bits.
---
 tests/data/acpi/aarch64/virt/MPAM.mpam | Bin 0 -> 324 bytes
 tests/data/acpi/aarch64/virt/PPTT.mpam | Bin 0 -> 220 bytes
 2 files changed, 0 insertions(+), 0 deletions(-)
 create mode 100644 tests/data/acpi/aarch64/virt/MPAM.mpam
 create mode 100644 tests/data/acpi/aarch64/virt/PPTT.mpam

diff --git a/tests/data/acpi/aarch64/virt/MPAM.mpam b/tests/data/acpi/aarch64/virt/MPAM.mpam
new file mode 100644
index 0000000000000000000000000000000000000000..476b4db3d3b36cd3b28c78674a330d934e647b4e
GIT binary patch
literal 324
zcmeYbaP)OyWME(vaq@Te2v%^42yj*a0-z8Bhz+6>fEWxOFmQuu2L^_#5D_?e1<ryn
zQqcGyb6|i4#(>fZKpHH+0Ac=RG&Psd_}I*c*};aUHUY?I0*NIc%)bcYBY_J@Y!DNh
M`Cv1kPDNG@003bS0RR91

literal 0
HcmV?d00001

diff --git a/tests/data/acpi/aarch64/virt/PPTT.mpam b/tests/data/acpi/aarch64/virt/PPTT.mpam
new file mode 100644
index 0000000000000000000000000000000000000000..47f754956a09020edf198a467cc92fed25a5b03e
GIT binary patch
literal 220
zcmWFt2no5vz`($4;pFe^5v<@85#X!<1dKp25F11@h%hh+f@mbbD8s<;AI?``U=Uzn
z;NW*)U;~LsK-8;1<w0gx05Pf_kOqhz79_bGupXceAYx&5U|_-}$L_$u3{nep2N#eE
P0kMGqq<#qycK|T}ZjBHD

literal 0
HcmV?d00001

-- 
2.34.1


