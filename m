Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1426D606A32D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 03:44:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdJS1-0002Fd-8Y; Mon, 14 Dec 2026 22:43:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdJRx-0002FD-KO; Mon, 14 Dec 2026 22:43:37 -0500
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net ([162.243.164.118])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <tangtao1634@phytium.com.cn>)
 id 1xdJRv-0005Ya-7a; Mon, 14 Dec 2026 22:43:37 -0500
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
 by hzbj-icmmx-7 (Coremail) with UTF8SMTP id AQAAfwC3vcFctyBrp0UtCA--.65218S2; 
 Tue, 15 Dec 2026 11:43:24 +0800 (CST)
Received: from phytium.com.cn (unknown [218.76.62.144])
 by mail (Coremail) with SMTP id AQAAf8DwsHNTtyBrLecIAQ--.61373S3;
 Tue, 15 Dec 2026 11:43:16 +0800 (CST)
From: Tao Tang <tangtao1634@phytium.com.cn>
To: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>,
 Tao Tang <tangtao1634@phytium.com.cn>
Subject: [PATCH 0/6] hw/arm/smmuv3: Fix CMD_ATC_INV and register accesses
Date: Tue, 15 Dec 2026 11:43:09 +0800
Message-Id: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: AQAAf8DwsHNTtyBrLecIAQ--.61373S3
X-CM-SenderInfo: pwdqw3tdrrljuu6sx5pwlxzhxfrphubq/1tbiAQAJBWse8kgF+wAcsg
Authentication-Results: hzbj-icmmx-7; spf=neutral smtp.mail=tangtao163
 4@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjvJXoW7WrWDAF1rJFW7Xry3Zw4UCFg_yoW8Gry7pa
 yFkwn8Kw4xCayfWryfZa1xZFy3Ga1fJr12vrsrKry5Aw1jvryrtF4jkrW5Ja4UurnrCr4Y
 gF1S9F4kur1Ut3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUj1kv1TuYvTs0mT0YCTnIWj
 DUYxn0WfASr-VFAU7a7-sFnT9fnUUIcSsGvfJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUU
 UUUUU
Received-SPF: pass client-ip=162.243.164.118;
 envelope-from=tangtao1634@phytium.com.cn;
 helo=zg8tmtyylji0my4xnjqumte4.icoremail.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

I've split patches 20-25 out of the v6 Secure SMMUv3 series [1].
These changes apply to the existing SMMUv3 model and can be merged
independently. I've kept all changes related to Secure state in the
Secure SMMUv3 series.

The first patch fixes the checks for CMD_ATC_INV. The remaining patches
handle MSI configuration registers when MSI is unsupported and guard
writes to CR2, the stream table registers and the queue registers.

I'll send v7 of the Secure SMMUv3 series on top of these patches.
GitLab CI passed on the full v7 branch, including these six patches [2].

Best regards,
Tao

[1] https://lore.kernel.org/qemu-devel/20261114154623.3599750-1-tangtao1634@phytium.com.cn/
[2] https://gitlab.com/TaoTang/qemu/-/pipelines/3197207573

Tao Tang (6):
  hw/arm/smmuv3: Fix ATC invalidation command checks
  hw/arm/smmuv3: Make GERROR_IRQ_CFG registers RES0 without MSI
  hw/arm/smmuv3: Ignore CR2 writes while the SMMU is enabled
  hw/arm/smmuv3: Guard stream table register writes
  hw/arm/smmuv3: Guard command queue register writes
  hw/arm/smmuv3: Guard event queue register writes

 include/hw/arm/smmuv3-common.h |   3 +
 hw/arm/smmuv3.c                | 151 +++++++++++++++++++++++++--------
 2 files changed, 118 insertions(+), 36 deletions(-)


base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
-- 
2.34.1


