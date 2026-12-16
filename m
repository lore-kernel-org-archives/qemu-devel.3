Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB8D606A338
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=0Yb+Y8zi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSM-0007DS-3C; Wed, 16 Dec 2026 02:29:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS3-0006vi-V2; Wed, 16 Dec 2026 02:29:28 -0500
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRx-0002sE-Ri; Wed, 16 Dec 2026 02:29:27 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=gINWUNWQgc4w/J6PjT78DVmtuPeZWs85YNRdKm5beS8=;
 b=0Yb+Y8zibczN1+igy5WxT9Sjp+dotz7iqcqBkwvJPMjffiYtQJ/hTHCpcywnPfuOxPQJ+j5Pu
 4SyJRArDM/72oz1WphdVpGEzoNwGNFqrSoK1/slOhVsR49S5y7KIQD/SI02Cfh/8gAJOC8DBhQ7
 ZRB/PBTghXb1kFSaihGmJzc=
Received: from mail.maildlp.com (unknown [172.19.163.104])
 by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jq59C73SJzRhqB;
 Wed, 16 Dec 2026 15:27:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 086DA4058C;
 Wed, 16 Dec 2026 15:29:17 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:16 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 09/31] hw/arm/mpam: Add mpam-msc-mem memory-side MSC subtype
Date: Wed, 16 Dec 2026 15:28:55 +0800
Message-ID: <20261216072917.1129052-10-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.221;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout06.his.huawei.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Add the mpam-msc-mem subtype, a memory-side MSC.  It advertises the
identity features every MSC has (the PARTID space, RIS, the ESR
surface, and PARTID narrowing when the internal space is smaller) and
no partitioning controls; the bandwidth controls arrive with their
own patch.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
v2:
- Match the IHI 0099 register names, field names and addresses.
---
 hw/arm/mpam.c | 81 ++++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 1 deletion(-)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index 06c23de6b1..6253d1eda5 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -247,6 +247,10 @@ typedef struct MPAMMSCState {
     uint8_t num_ris;
 } MPAMMSCState;
 
+typedef struct MPAMMSCMemState {
+    MPAMMSCState parent;
+} MPAMMSCMemState;
+
 DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, TYPE_MPAM_MSC);
 
 static bool mpam_has_csu_mon(Mpamf *mf)
@@ -261,6 +265,9 @@ static bool mpam_has_mbwu_mon(Mpamf *mf)
            FIELD_EX32(mf->msmon_idr, MPAMF_MSMON_IDR, MSMON_MBWU);
 }
 
+DECLARE_INSTANCE_CHECKER(MPAMMSCMemState, MPAM_MSC_MEM_DEVICE,
+                         TYPE_MPAM_MSC_MEM);
+
 static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
 {
     MPAMMSCState *s = MPAM_MSC_DEVICE(opaque);
@@ -379,13 +386,70 @@ static void mpam_msc_realize(DeviceState *dev, Error **errp)
         return;
     }
     s->mpamf = g_new0(Mpamf, s->num_ris);
-    mpam_msc_state_init(s);
 
     memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
                           MPAM_SIZE);
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mr);
 }
 
+/*
+ * Fill in the identity registers every MSC implements: the PARTID and
+ * RIS geometry, the ESR surface and the PARTID narrowing map.  The
+ * partitioning and monitor IDRs are subtype specific.
+ */
+static void mpamf_init_common(MPAMMSCState *s, bool has_extd_esr)
+{
+    for (int i = 0; i < s->num_ris; i++) {
+        Mpamf *mpamf = &s->mpamf[i];
+
+        /*
+         * No implementation-defined IDRs: HAS_IMPL_IDR == 0, so
+         * NO_IMPL_PART/NO_IMPL_MSMON are RES0 (IHI 0099 9.5).
+         */
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, PARTID_MAX,
+                                s->num_partid - 1);
+        /* PMG partitioning is not modelled: a single PMG (PMG_MAX == 0). */
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, PMG_MAX, 0);
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, EXT, 1);
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_RIS, s->num_ris > 1);
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, RIS_MAX,
+                                s->num_ris > 1 ? s->num_ris - 1 : 0);
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_ESR, 1);
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_EXTD_ESR,
+                                has_extd_esr);
+        mpamf->idr = FIELD_DP64(mpamf->idr, MPAMF_IDR, HAS_PARTID_NRW,
+                                s->num_int_partid < s->num_partid);
+
+        mpamf->iidr = FIELD_DP32(mpamf->iidr, MPAMF_IIDR, IMPLEMENTER,
+                                 MPAM_IIDR_IMPLEMENTER);
+        mpamf->iidr = FIELD_DP32(mpamf->iidr, MPAMF_IIDR, REVISION, 0);
+        mpamf->iidr = FIELD_DP32(mpamf->iidr, MPAMF_IIDR, VARIANT, 0);
+        mpamf->iidr = FIELD_DP32(mpamf->iidr, MPAMF_IIDR, PRODUCT_ID, 'Q');
+
+        mpamf->aidr = FIELD_DP32(mpamf->aidr, MPAMF_AIDR, ARCH_MINOR_REV, 1);
+        mpamf->aidr = FIELD_DP32(mpamf->aidr, MPAMF_AIDR, ARCH_MAJOR_REV, 1);
+
+        if (s->num_int_partid < s->num_partid) {
+            mpamf->partid_nrw_idr =
+                FIELD_DP32(mpamf->partid_nrw_idr, MPAMF_PARTID_NRW_IDR,
+                           INTPARTID_MAX, s->num_int_partid - 1);
+        }
+    }
+}
+
+static void mpam_msc_mem_realize(DeviceState *dev, Error **errp)
+{
+    MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
+
+    mpam_msc_realize(dev, errp);
+    if (*errp) {
+        return;
+    }
+
+    mpamf_init_common(s, true);
+    mpam_msc_state_init(s);
+}
+
 static const Property mpam_msc_props[] = {
     DEFINE_PROP_UINT8("num-ris", MPAMMSCState, num_ris, 1),
     DEFINE_PROP_UINT32("num-partid", MPAMMSCState, num_partid, 1),
@@ -403,6 +467,13 @@ static void mpam_msc_init(ObjectClass *klass, const void *data)
     device_class_set_legacy_reset(dc, mpam_msc_reset);
 }
 
+static void mpam_msc_mem_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    dc->realize = mpam_msc_mem_realize;
+}
+
 static const TypeInfo mpam_msc_info = {
     .name = TYPE_MPAM_MSC,
     .parent = TYPE_SYS_BUS_DEVICE,
@@ -410,8 +481,16 @@ static const TypeInfo mpam_msc_info = {
     .class_init = mpam_msc_init
 };
 
+static const TypeInfo mpam_msc_mem_info = {
+    .name = TYPE_MPAM_MSC_MEM,
+    .parent = TYPE_MPAM_MSC,
+    .instance_size = sizeof(MPAMMSCMemState),
+    .class_init = mpam_msc_mem_init
+};
+
 static void mpam_register_types(void)
 {
     type_register_static(&mpam_msc_info);
+    type_register_static(&mpam_msc_mem_info);
 }
 type_init(mpam_register_types);
-- 
2.34.1


