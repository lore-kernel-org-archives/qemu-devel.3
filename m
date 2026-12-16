Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C1F606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=CaT33hwb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdjSN-0007EX-9p; Wed, 16 Dec 2026 02:29:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjS4-0006wO-A4; Wed, 16 Dec 2026 02:29:28 -0500
Received: from canpmsgout04.his.huawei.com ([113.46.200.219])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ruanjinjie@huawei.com>)
 id 1xdjRx-0002md-3I; Wed, 16 Dec 2026 02:29:27 -0500
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
 c=relaxed/relaxed; q=dns/txt; h=From;
 bh=Q7+0Vffr0PHL4rV5dWRxvd5uqfGao8JZc5yKygS5uew=;
 b=CaT33hwbcPsApAJraw4z5N1OGJthp9Lc24Qry1/P1djUZqhGwsT9sM0JxR1veWwN6QZqwR2Hp
 OCk3Qzm+yBdODnLBYbvZ5tldc2Fw1AC6yHe1vr+m2kGmKpK0DXIbIFtuFUfM24PIe/rBM8ut65w
 BKoYHyoqXpHwEHESKkAaObw=
Received: from mail.maildlp.com (unknown [172.19.163.0])
 by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jq59D16QZz1prKr;
 Wed, 16 Dec 2026 15:27:44 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
 by mail.maildlp.com (Postfix) with ESMTPS id 6F89C4058B;
 Wed, 16 Dec 2026 15:29:16 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 16 Dec
 2026 15:29:15 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <ruanjinjie@huawei.com>,
 <jonathan.cameron@oss.qualcomm.com>, <armbru@redhat.com>,
 <michael.roth@amd.com>, <eblake@redhat.com>, <farosas@suse.de>,
 <lvivier@redhat.com>, <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>,
 <fustini@kernel.org>
Subject: [PATCH v3 08/31] hw/arm/mpam: Add MPAM MSC base device
Date: Wed, 16 Dec 2026 15:28:54 +0800
Message-ID: <20261216072917.1129052-9-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216072917.1129052-1-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
Received-SPF: pass client-ip=113.46.200.219;
 envelope-from=ruanjinjie@huawei.com; helo=canpmsgout04.his.huawei.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jonathan Cameron <Jonathan.Cameron@huawei.com>

Add the mpam-msc sysbus device: the per-RIS register bank, the
selector state and the device properties the board sets (num-ris,
num-partid, num-int-partid), the MMIO region and the handlers for the
identification registers.

The MMIO interface is 32-bit only, as IHI 0099 9.1 only requires
32-bit MMR accesses to be single-copy atomic; the 64-bit MPAMF_IDR is
read as two 32-bit halves, with its EXT high half at 0x4.

The base type registers no features; the mpam-msc-mem and
mpam-msc-cache subtypes assemble their feature IDR fields.  The
power-on state is shared between realize and reset.

Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 hw/arm/mpam.c | 203 ++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 203 insertions(+)

diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
index fcf492cd8d..06c23de6b1 100644
--- a/hw/arm/mpam.c
+++ b/hw/arm/mpam.c
@@ -212,3 +212,206 @@ REG32(MPAMCFG_MBW_PBM0, 0x2000)
 #define MPAM_CACHE_PART 32
 /* Implementer 0 is reserved for software; product ID 'Q'. */
 #define MPAM_IIDR_IMPLEMENTER 0
+
+typedef struct Mpamf {
+    uint64_t idr;
+    uint32_t iidr;
+    uint32_t aidr;
+    uint32_t cpor_idr;
+    uint32_t ccap_idr;
+    uint32_t mbw_idr;
+    uint32_t pri_idr;
+    uint32_t partid_nrw_idr;
+    uint32_t msmon_idr;
+    uint32_t csumon_idr;
+    uint32_t mbwumon_idr;
+    uint32_t err_msi_mpam;
+    uint32_t err_msi_addr_l;
+    uint32_t err_msi_addr_h;
+    uint32_t err_msi_data;
+    uint32_t err_msi_attr;
+    uint32_t cfg_part_sel;
+} Mpamf;
+
+typedef struct MPAMMSCState {
+    SysBusDevice parent_obj;
+
+    Mpamf *mpamf;
+
+    uint8_t ris;
+    uint16_t part_sel; /* Technically per ris, but in same reg */
+    bool internal_part_sel;
+    struct MemoryRegion mr;
+    uint32_t num_partid;
+    uint32_t num_int_partid;
+    uint8_t num_ris;
+} MPAMMSCState;
+
+DECLARE_INSTANCE_CHECKER(MPAMMSCState, MPAM_MSC_DEVICE, TYPE_MPAM_MSC);
+
+static bool mpam_has_csu_mon(Mpamf *mf)
+{
+    return FIELD_EX32(mf->idr, MPAMF_IDR, HAS_MSMON) &&
+           FIELD_EX32(mf->msmon_idr, MPAMF_MSMON_IDR, MSMON_CSU);
+}
+
+static bool mpam_has_mbwu_mon(Mpamf *mf)
+{
+    return FIELD_EX32(mf->idr, MPAMF_IDR, HAS_MSMON) &&
+           FIELD_EX32(mf->msmon_idr, MPAMF_MSMON_IDR, MSMON_MBWU);
+}
+
+static uint64_t mpam_msc_read_reg(void *opaque, hwaddr offset, unsigned size)
+{
+    MPAMMSCState *s = MPAM_MSC_DEVICE(opaque);
+    Mpamf *mpamf = &s->mpamf[s->ris];
+
+    switch (offset) {
+    case A_MPAMF_IDR:
+        return mpamf->idr;
+    case A_MPAMF_IDR + 0x04:
+        /* 64-bit MPAMF_IDR (EXT == 1 in this model): the high half. */
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, EXT)) {
+            return 0;
+        }
+        return extract64(mpamf->idr, 32, 32);
+    case A_MPAMF_IIDR:
+        return mpamf->iidr;
+    case A_MPAMF_AIDR:
+        return mpamf->aidr;
+    case A_MPAMF_PARTID_NRW_IDR: {
+        return mpamf->partid_nrw_idr;
+    }
+    case A_MPAMF_MSMON_IDR:
+        if (!FIELD_EX32(mpamf->idr, MPAMF_IDR, HAS_MSMON)) {
+            return 0;
+        }
+        return mpamf->msmon_idr;
+    case A_MPAMF_CSUMON_IDR:
+        if (!mpam_has_csu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of CSUMON_IDR with no CSU monitor\n");
+            return 0;
+        }
+        return mpamf->csumon_idr;
+    case A_MPAMF_MBWUMON_IDR:
+        if (!mpam_has_mbwu_mon(mpamf)) {
+            qemu_log_mask(LOG_UNIMP,
+                "MPAM: Unexpected read of MBWUMON_IDR with no MBWU monitor\n");
+            return 0;
+        }
+        return mpamf->mbwumon_idr;
+    default:
+        qemu_log_mask(LOG_UNIMP, "MPAM: Unexpected read of %lx\n", offset);
+        return 0x0;
+    }
+}
+
+static void mpam_msc_write_reg(void *opaque, hwaddr offset, uint64_t value,
+                               unsigned size)
+{
+    switch (offset) {
+    default:
+        qemu_log_mask(LOG_UNIMP,
+                      "MPAM: Write to unexpected register Addr %lx Value=%lx\n",
+                      offset, value);
+    }
+}
+
+/*
+ * IHI 0099 B.d 9.1 only requires 32-bit MMR accesses to be single-copy
+ * atomic.  The interface is therefore 32-bit only: the 64-bit MPAMF_IDR
+ * is read as two halves, with the high half at offset 0x4 present when
+ * MPAMF_IDR.EXT is set.
+ */
+static const MemoryRegionOps mpam_msc_ops = {
+    .read = mpam_msc_read_reg,
+    .write = mpam_msc_write_reg,
+    .endianness = DEVICE_LITTLE_ENDIAN,
+    .valid = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+        .unaligned = false,
+    },
+    .impl = {
+        .min_access_size = 4,
+        .max_access_size = 4,
+    },
+};
+
+/*
+ * Power-on state of the MSC, shared between realize and reset.
+ */
+static void mpam_msc_state_init(MPAMMSCState *s)
+{
+    s->ris = 0;
+    s->part_sel = 0;
+    s->internal_part_sel = false;
+}
+
+static void mpam_msc_reset(DeviceState *dev)
+{
+    MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
+
+    mpam_msc_state_init(s);
+}
+
+static void mpam_msc_realize(DeviceState *dev, Error **errp)
+{
+    MPAMMSCState *s = MPAM_MSC_DEVICE(dev);
+
+    /* IHI 0099: MPAMCFG_PART_SEL.RIS is 4 bits, so at most 16 RIS. */
+    if (s->num_ris < 1 || s->num_ris > MPAM_MSC_MAX_NUM_RIS) {
+        error_setg(errp, "num-ris must be in the range 1..%d",
+                   MPAM_MSC_MAX_NUM_RIS);
+        return;
+    }
+    /* PARTID_MAX is a 16-bit field. */
+    if (s->num_partid < 1 || s->num_partid > 65536) {
+        error_setg(errp, "num-partid must be in the range 1..65536");
+        return;
+    }
+    if (s->num_int_partid == 0) {
+        s->num_int_partid = s->num_partid;
+    }
+    if (s->num_int_partid > 65536) {
+        error_setg(errp, "num-int-partid must be <= 65536");
+        return;
+    }
+    s->mpamf = g_new0(Mpamf, s->num_ris);
+    mpam_msc_state_init(s);
+
+    memory_region_init_io(&s->mr, OBJECT(s), &mpam_msc_ops, s, "mpam_msc",
+                          MPAM_SIZE);
+    sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->mr);
+}
+
+static const Property mpam_msc_props[] = {
+    DEFINE_PROP_UINT8("num-ris", MPAMMSCState, num_ris, 1),
+    DEFINE_PROP_UINT32("num-partid", MPAMMSCState, num_partid, 1),
+    DEFINE_PROP_UINT32("num-int-partid", MPAMMSCState, num_int_partid, 0),
+};
+
+static void mpam_msc_init(ObjectClass *klass, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(klass);
+
+    device_class_set_props(dc, mpam_msc_props);
+    dc->realize = mpam_msc_realize;
+    /* Board-internal sysbus devices; not creatable from the command line. */
+    dc->user_creatable = false;
+    device_class_set_legacy_reset(dc, mpam_msc_reset);
+}
+
+static const TypeInfo mpam_msc_info = {
+    .name = TYPE_MPAM_MSC,
+    .parent = TYPE_SYS_BUS_DEVICE,
+    .instance_size = sizeof(MPAMMSCState),
+    .class_init = mpam_msc_init
+};
+
+static void mpam_register_types(void)
+{
+    type_register_static(&mpam_msc_info);
+}
+type_init(mpam_register_types);
-- 
2.34.1


