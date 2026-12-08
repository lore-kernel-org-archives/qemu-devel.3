Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38AF606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcyEkZn3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xayOu-0000ww-Pd; Tue, 08 Dec 2026 11:50:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xawZz-0001HF-RH
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:54:08 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xawZu-000336-34
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 09:54:04 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f0213202fdso6022235ad.3
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 06:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796741640; x=1797346440; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ETFCAEbc0nDM7JEp8T99sxrjo0hVL5Yn5rI9gRU6WQI=;
 b=vcyEkZn34ZRLDOCfHxtA2pYiJVEuFb7VCJWthtdnj9Y4s9H9NQ6c4MsyO7oybiWN0p
 9Uhhgk6As0CljCgKhSWCTbSRNan+QBk0BEcKvtLsp8UDOwpo7JFwuQQpxnlQ/9HqsUzO
 1dLKKAQhzZ8kOceRx+95wOVgfd2RO1f6bkHZtlQUBVBDK5I5zQp5OMv5aBI7k9yZgQSj
 9Cg82Zdw5RVtnN1yoRtxDgTkbO/X4G4aBulUCD0iOw0XmGRfBmMyz9uChvB5a/oATBDI
 4bIvVCgQo6oqA6FK2Ho5nDJNPBaEo4fkGas3uLGCfCWAtbDOXyJpkRS3rxdiBw1bBY1I
 SoDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796741640; x=1797346440;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ETFCAEbc0nDM7JEp8T99sxrjo0hVL5Yn5rI9gRU6WQI=;
 b=kfOUmMgJT6tiHorQkTyp48UHQe9JDKNO9vfLG6bJugEn33nfhuRAofTUEMHFVmPQnI
 H8eQao+/u+bF6E5jw4QFTLK9bbik+Nsg4nRnt2n0p1tDCe2okchWUCTkOogDgUQ228yI
 QjvinEENrR4fBUPAALDC9lvOt6VSbDbPIys6DEdCfeLRfx+Gc9WCYfIpHYUf/0+x3udm
 lEoNj4NfxupLs6pUZsGMhL0evgZLHInIAT3gimWghbk8kkGO5LwfkYxe1aOPmxnvSfo5
 DLOl4olZE3SI2wbLdVKZ2ivVdW4MT7Tkix3L0X2Tku9q+7UFp9NjPqa53j0/rzOlC4mC
 WOmg==
X-Gm-Message-State: AB4q+uFuNHH73t/w/+w7r80K3GWTFZEAdZrCq/s84pcqRc1FX+zWpb9O
 ma+vzC/Uz4l0CoNK2BWw5Zlwau06KMv/8V1pf0kbO9Q12uyU80x8H9c+/RVnXtW7Ni4=
X-Gm-Gg: AZFdTZfsA27n3UP3PU60A9FvJFpPVsbNAUlofn2TYRsh1kWCKV+myrokDmtkhRS8EoT
 viemzS38ljjFpx3QMmeL87BNFbt4EfCf7KU/lV7IFQWWEgMVQ22SHMH7q7MZoF0s7uqQlEvuAYZ
 +S7LYfcGA7qwuNdqeKcWSRVkJ1F+jLDH3v0Vh1MW0jvySem9d9ySuMOJ/gy4zTD+lGOijSWGILk
 OrU42v6h0mPT8y1zjtnvBW5Bs8rg6V4ebiVRl4NrArgKp0RNaj6iOU25tpNo6Ak7q0lL50duDdJ
 JBpUS9vcJlSgQNfLKT7doStkrl5/+dpp9otzPtRDOGDKFUHnjw9uvKNzJgfI3ZB3Y5Z8FLMmXnt
 o7fOvsRBdMN2Mh/uQEVPp0yGwfed5HciW3EfUaZn/neZNldEs1rJAl0+M8Yt2xVsqvtjzuhzd1l
 O40okug/FDi7ZPDV0KKmPQZB31xC8wzneZznqGXFHsLbxwmjwcYcueiGjI2zdVHwgL8EQj2gyV7
 bZTkHvdKNqqtRWjhEUHUOhq7ZdYjCi65uUaJBAvfzHZNIRMaF3f6jhX4o980L/N7o8jfsf69k2k
 nYK2QBBcB7Ic/O+WLRaLit3s0PbHyYatcL1w+Yu/N8YC/xdvKPdQ/0WFrdZ24tNnmfEwXdFs8ga
 TFvdloFb5Uy7uL+qx33u79dnmg+drBa2v4vwtDWCqsukVZ8JQz6pONXj6j1AkFPVZLASLQIY=
X-Received: by 2002:a17:903:3805:b0:2e6:7c6:8d40 with SMTP id
 d9443c01a7336-2f1ba15e146mr127466325ad.27.1796741639594; 
 Tue, 08 Dec 2026 06:53:59 -0800 (PST)
Received: from IDLab.localdomain ([150.107.57.112])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f3d10f2770sm32741325ad.59.2026.12.08.06.53.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:53:59 -0800 (PST)
From: ccoliu <frgnd5433@gmail.com>
To: qemu-devel@nongnu.org
Cc: ccoliu <frgnd5433@gmail.com>, Titus Rwantare <titusr@google.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH] hw/i2c/pmbus: fix the STATUS_WORD bit set by pmbus_cml_error()
Date: Tue,  8 Dec 2026 22:53:43 +0800
Message-Id: <20261208145343.2677828-1-frgnd5433@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=frgnd5433@gmail.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.678,
 HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Dec 2026 11:50:42 -0500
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmbus_cml_error() ORs PMBUS_STATUS_CML into STATUS_WORD. However,
PMBUS_STATUS_CML is the command code of the STATUS_CML register
(0x7E), not the CML fault bit itself.

With 0x7E in STATUS_WORD, the host may see errors that did not
happen, such as PB_STATUS_TEMPERATURE, PB_STATUS_VIN_UV and
PB_STATUS_IOUT_OC.

To fix the issue, set the PB_STATUS_CML bit instead of
PMBUS_STATUS_CML in pmbus_cml_error(), and add a test to check that
only PB_STATUS_CML is set when the fault happens (writing an invalid
page).

Fixes: 38870253f1d1 ("hw/i2c: pmbus: fix error returns and guard against out of range accesses")
AI-used-for: code, tests
Signed-off-by: ccoliu <frgnd5433@gmail.com>
---
 hw/i2c/pmbus_device.c      |  2 +-
 tests/qtest/adm1272-test.c | 15 +++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/hw/i2c/pmbus_device.c b/hw/i2c/pmbus_device.c
index 1ca117bd..e0092850 100644
--- a/hw/i2c/pmbus_device.c
+++ b/hw/i2c/pmbus_device.c
@@ -309,7 +309,7 @@ void pmbus_idle(PMBusDevice *pmdev)
 static void pmbus_cml_error(PMBusDevice *pmdev)
 {
     for (int i = 0; i < pmdev->num_pages; i++) {
-        pmdev->pages[i].status_word |= PMBUS_STATUS_CML;
+        pmdev->pages[i].status_word |= PB_STATUS_CML;
         pmdev->pages[i].status_cml |= PB_CML_FAULT_INVALID_CMD;
     }
 }
diff --git a/tests/qtest/adm1272-test.c b/tests/qtest/adm1272-test.c
index 2abda8d5..78e49fc5 100644
--- a/tests/qtest/adm1272-test.c
+++ b/tests/qtest/adm1272-test.c
@@ -426,6 +426,20 @@ static void test_voltage_faults(void *obj, void *data, QGuestAllocator *alloc)
 
 }
 
+static void test_invalid_page(void *obj, void *data, QGuestAllocator *alloc)
+{
+    QI2CDevice *i2cdev = (QI2CDevice *)obj;
+    uint16_t status_word;
+    uint8_t i2c_byte;
+
+    i2c_set8(i2cdev, PMBUS_PAGE, 1);
+    status_word = adm1272_i2c_get16(i2cdev, PMBUS_STATUS_WORD);
+    g_assert_cmphex(status_word, ==, PB_STATUS_CML);
+
+    i2c_byte = i2c_get8(i2cdev, PMBUS_STATUS_CML);
+    g_assert_true((i2c_byte & PB_CML_FAULT_INVALID_CMD) != 0);
+}
+
 static void adm1272_register_nodes(void)
 {
     QOSGraphEdgeOptions opts = {
@@ -441,5 +455,6 @@ static void adm1272_register_nodes(void)
     qos_add_test("test_rw_regs", "adm1272", test_rw_regs, NULL);
     qos_add_test("test_ro_regs", "adm1272", test_ro_regs, NULL);
     qos_add_test("test_ov_faults", "adm1272", test_voltage_faults, NULL);
+    qos_add_test("test_invalid_page", "adm1272", test_invalid_page, NULL);
 }
 libqos_init(adm1272_register_nodes);
-- 
2.34.1


