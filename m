Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927F9606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjZXmbvk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaRK5-0008BM-MV; Mon, 07 Dec 2026 00:31:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xaRK1-0008B5-HZ
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 00:31:33 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dherechaitanya@gmail.com>)
 id 1xaRJz-0008L1-FH
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 00:31:33 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce12ecc2af9so942946a12.1
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 21:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796621488; x=1797226288; darn=nongnu.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=H9VTEyClXXVeuqJwuU9qje86424FT9MjimthrLvj6hE=;
 b=cjZXmbvkxIfRD0xYtx5uEfxcBI4HBHI0ZgEFYYhFolOOthCsMTOCaTfdxxqYqaY8hD
 mXWVXJHWBV6xpNnc98ieFyYM7B3HRJaJAuLh8tGsPMFwTOn8keSIkrqw25qwHU5ZZvOk
 VmGzZ3lqzSHEJv8iAV4fWJXWFdnqtYDLY+B2XJJcHkJniinpCCxWAkUHsyABFHFFiJzk
 P963IKk55X+n69NdlomzcUKD4l7Ll21CO4CRxp1URoWcWOP1h4/WLrP46L4Xssx3WfDc
 WazgiV/pdsNZq40Motsqfdm0bpNzthe8BEwhlgIqZc1vyY+S3HwqF0Nv4KyviHjcgxMg
 le9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796621488; x=1797226288;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=H9VTEyClXXVeuqJwuU9qje86424FT9MjimthrLvj6hE=;
 b=eCBBOcphNwOys0yYWrxMZMOrPyzEZT3ksk4OKs5qhHJYD0ipQ3e7QPHyXoeUtpOki8
 3PgrrNJCiuFIOkdKE8mYOVl/jMu7ZGNown5KIhkYNWUsJIFCCxHNodtm7rsfO0YL+HkX
 9Xtj7uNEMATux7SgRtJD9jHR79K5LxbpJrVQ0G+NanpzxS1XsxdeiaXD6GQDyuR6dBw2
 yp+WOIW1TTBl3ACZS+A9WXB9JLhjM6LZL08QnA2GgY4I02pSiFd8t/6ibartPpLnHEBN
 kvTw8NkKjK3NibHWL1l8b+3LKUCvRpNkyczR7RN0Om3Q3AumTb4UdaccZ/Wz4ZjVn7Mm
 GcmA==
X-Gm-Message-State: AB4q+uEFLkJVJaTtAGzt9THD/RZE+iUB/UWRG9AdBzOc5KjvsY/94Dxw
 NKK4LVYZEO2GG53/BgEaCvF4C6vsOy+VM9rn1qsegGQADFU0C4zofrHn
X-Gm-Gg: AZFdTZckPOuyB/SCds/34YoySAqJctOA7m4thM8OqC/eJpp/1P0UylGsrJ69JXUbyQf
 0De5f78gPmTcJKznp5tocYh1CLWXtOZlm2JFwH3Gtjv35GtPhwWLt+l8ObNyDouujPC0QQaSCWo
 M2qyT7gxhL7hzaMQubErvjVWeiKPYoeBCiCCWlhDEUAgcGeFzPqcX/Lad4O2XFoauAGo6tk+W5C
 BCNqUtfa+C9F4eG+rWfsbzkYpfPtL2paN22yFBQLVKcqDAaLsxg35q1KNPc24e0WaEUQWjSBR8g
 huR03Ct5jgL11HWWu6Knm48NEgobBNDvTBpA6K52GDf3ykjaZecBuqvoAFuTv/1pmSv8SGLTgRx
 aKBVUG4eQs8OY5Gf1xZwac7kCnfeBHLfCoZK/Q4sLwnvpMIDq31+C1Jv9Hqxv7DDOkTy1mLQCnP
 YIs4cBehPDyVhuWJarv85pzitgo0xUhkSL3DHqKWrUSmpAPDA1ZEXzPefruLNm34n/jUVnwYz1F
 hzYbRHFLmjHmZXROJXZmGnps13LC9cXEAcaHysUSW2cK4sTK1gS/6WiC/xGDXTi3UhKWLHpB6n2
 j6o26KvrqCS15rBLrrt3FAFmzKmzYO+wcCRy0BVxZa2zlgcoI1I4pnbQTC/nrLUdQTI=
X-Received: by 2002:a17:90b:5306:b0:3a4:7195:ecba with SMTP id
 98e67ed59e1d1-3b5e063169cmr5418611a91.20.1796621488104; 
 Sun, 06 Dec 2026 21:31:28 -0800 (PST)
Received: from [127.0.1.1] ([2402:e280:3e29:628:d6e6:dda5:770:900d])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54888sm14822086a91.11.2026.12.06.21.31.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:31:27 -0800 (PST)
From: Chaitanya Dhere <dherechaitanya@gmail.com>
Date: Mon, 07 Dec 2026 11:01:23 +0530
Subject: [PATCH] hw/net/e1000e: Enable PCIe AER reporting in DevCtl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fix-e1000-error-reporting-v1-1-5dda2afa4df2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKpEFmsC/yXMwQrCMBCE4Vcpe3ZhE6hGX0U81Dip6yEpmypC6
 bsb2+MHM/9CFaaodOkWMny0askN7tBRfA55BOujmbz4o/Ny4qRfhhMRhlkxNkzFZs0jSx/OfUo
 xIAzU/pOhjbf29ba7vu8vxPkfpHX9AcGO/N99AAAA
X-Change-ID: 20261207-fix-e1000-error-reporting-05895ffc8e8a
To: qemu-devel@nongnu.org
Cc: Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Jason Wang <jasowangio@gmail.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Chaitanya Dhere <dherechaitanya@gmail.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=dherechaitanya@gmail.com; helo=mail-pg1-x52d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

e1000e code initializes PCIe capability along with
AER but does not call pcie_cap_deverr_init() to initialize
the same. This masks out error reporting bits like CERE,
FERE, URRE, etc. Therefore, when guest OS attempts to
enable or perform error reporting, the errors are
prevented from reaching the root port.

Call pcie_cap_deverr_init() so guest writes to PCI_EXP_DEVCTL
take effect and reported errors reach the Root Port.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4574

Add a qtest to verify the error reporting bits can be written
to and read back as expected on the emulated e1000e PCIe device.

Signed-off-by: Chaitanya Dhere <dherechaitanya@gmail.com>
---
 hw/net/e1000e.c           |  1 +
 tests/qtest/e1000e-test.c | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/hw/net/e1000e.c b/hw/net/e1000e.c
index 96737ddb51..6a05a30f99 100644
--- a/hw/net/e1000e.c
+++ b/hw/net/e1000e.c
@@ -480,6 +480,7 @@ static void e1000e_pci_realize(PCIDevice *pci_dev, Error **errp)
         hw_error("Failed to initialize AER capability");
     }
 
+    pcie_cap_deverr_init(pci_dev);
     pcie_dev_ser_num_init(pci_dev, e1000e_dsn_offset,
                           e1000e_gen_dsn(macaddr));
 
diff --git a/tests/qtest/e1000e-test.c b/tests/qtest/e1000e-test.c
index 8300bf5a5b..c2e3d36fc6 100644
--- a/tests/qtest/e1000e-test.c
+++ b/tests/qtest/e1000e-test.c
@@ -25,6 +25,7 @@
 
 
 #include "qemu/osdep.h"
+#include "standard-headers/linux/pci_regs.h"
 #include "libqtest-single.h"
 #include "libqos/pci-pc.h"
 #include "net/eth.h"
@@ -181,6 +182,26 @@ static void test_e1000e_hotplug(void *obj, void *data, QGuestAllocator * alloc)
     qpci_unplug_acpi_device_test(qts, "e1000e_net", 0x06);
 }
 
+static void test_e1000e_aer(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QE1000E_PCI *e1000e = obj;
+    QPCIDevice *dev = &e1000e->pci_dev;
+    uint8_t cap;
+    uint8_t devctl, error_mask;
+
+    cap = qpci_find_capability(dev, PCI_CAP_ID_EXP, 0);
+    g_assert_cmpuint(cap, !=, 0);
+
+    error_mask = PCI_EXP_DEVCTL_CERE | PCI_EXP_DEVCTL_NFERE |
+           PCI_EXP_DEVCTL_FERE | PCI_EXP_DEVCTL_URRE;
+
+    devctl = qpci_config_readw(dev, cap + PCI_EXP_DEVCTL);
+    qpci_config_writew(dev, cap + PCI_EXP_DEVCTL, devctl | error_mask);
+    g_assert_cmphex(qpci_config_readw(dev, cap + PCI_EXP_DEVCTL) & error_mask,
+                        ==, error_mask);
+
+}
+
 static void data_test_clear(void *sockets)
 {
     int *test_sockets = sockets;
@@ -216,6 +237,7 @@ static void register_e1000e_test(void)
     qos_add_test("multiple_transfers", "e1000e",
                       test_e1000e_multiple_transfers, &opts);
     qos_add_test("hotplug", "e1000e", test_e1000e_hotplug, &opts);
+    qos_add_test("aer", "e1000e", test_e1000e_aer, &opts);
 }
 
 libqos_init(register_e1000e_test);

---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261207-fix-e1000-error-reporting-05895ffc8e8a

Best regards,
--  
Chaitanya Dhere <dherechaitanya@gmail.com>


