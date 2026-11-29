Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1CE606A31C
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 08:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=sAmKvkUy;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=Dq5VOD9m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:Date:Subject:To:in-reply-to:
	references; bh=XA0M1dt8KvhTW6FdUrAUImtI88RT5p804Zx5Ia8QJh0=; b=sAmKvkUy7XjZz6
	wLhs5AeYjTtIL/NpUPA/3ssE4GCRv404MuvuWinh1zAvVO0wXGUFO+RdYzmnqiaWwT1QsD78TtzSA
	786eM27oPgwIjd2ByLAafTjV20XCo2aE/jFgIQe7RIMrDnzrbsiPcwevuyBUVFg+05WvZDfWWv1BO
	16/1Und0Xxsk3zuEdUfpfPz2VhbR5we1y3/PCG8kGoZQAJgQHhywfsEAZFHrCf9HaUmLp4EkeztFX
	fE6LuzbY3tb0kV7yLYAhYh8pPJlrb0iCp3ZFHLsnnWOvDKjlGBsKCAkfYUfYxrE+wV47e1seGEZ0x
	nqx2Pg+tJuNZw/lAiNew==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXa5J-000230-OH; Sun, 29 Nov 2026 03:16:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <domestos48@mail.ru>)
 id 1xXa4u-00020j-EK; Sun, 29 Nov 2026 03:16:10 -0500
Received: from send82.i.mail.ru ([89.221.237.177])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <domestos48@mail.ru>)
 id 1xXa4i-0002Oc-VN; Sun, 29 Nov 2026 03:16:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
 s=mail4; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:From:Sender:Reply-To:To:Cc:Content-Type:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
 List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
 X-Cloud-Ids:Disposition-Notification-To;
 bh=XA0M1dt8KvhTW6FdUrAUImtI88RT5p804Zx5Ia8QJh0=; t=1795940154; x=1796030154; 
 b=Dq5VOD9m1v8j2KygQd2eer5HUI6ueuzAksiHnGG0353omxgfrZBvJjVI4rbwjyBAqMhQ7Q4LwOa
 5KUHfQXxDFl40QXfPVm4OxOS+lSiz7YKU0JUIZKc38NhunDAt1AucfosbnzE1INdLxu0yy+iDI5/1
 Zdsz6CCqItBh47BmPQvW8aLW/VTcpgWK0wQ64GaSpnW4Y2Q2msUXaimn7dSCoApbwvVEow0W+tGGn
 AjPJuXxP0+CNOqprwJavCPGvMjhYej4zvks866ar2rES0u4vnP8NI/AuTG82TGXOxDqUgg77RUfbY
 U+wGxJZDxMsmIrB80RT8nEh4QHdDOVHMrhzg==;
Received: by exim-smtp-558c69478d-fswg4 with esmtpa (envelope-from
 <domestos48@mail.ru>)
 id 1xXa4b-000000007sb-17dG; Sun, 29 Nov 2026 11:15:49 +0300
To: qemu-devel@nongnu.org
Cc: Dmitry Kokorev <domestos48@mail.ru>, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-riscv@nongnu.org (open list:RISC-V TCG CPUs)
Subject: [PATCH] hw/riscv: fix IOTINVAL.GVMA for nested translation
Date: Sun, 29 Nov 2026 11:15:34 +0300
Message-ID: <20261129081534.437370-1-domestos48@mail.ru>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Authentication-Results: exim-smtp-558c69478d-fswg4;
 auth=pass smtp.auth=domestos48@mail.ru
 smtp.mailfrom=domestos48@mail.ru
X-Mailru-Src: smtp
X-7564579A: B8F34718100C35BD
X-77F55803: 4F1203BC0FB41BD9D70A5F1A44F40AC4FAA84C22083CA6D929F333EA9FB08A43182A05F538085040F8BD155BDA8676EF3DE06ABAFEAF67052C4E4ACF51EC2BDBF397C6F99CD4234EF65AAC9D8C52D1E3
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE7DFF8C1C3012D6F1AEA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637AC83A81C8FD4AD23D82A6BABE6F325AC2E85FA5F3EDFCBAA7353EFBB553375669F88000598BFA2335F009F3A6C4199F6636C0E35384EC3D17E0429D31F39D52B8EEF46B7454FC60B9742502CCDD46D0D97AD43380FEE24CAF6B57BC7E64490611E7FA7ABCAF51C92176DF2183F8FC7C0998E19D2343267C68941B15DA834481F9449624AB7ADAF37BA3038C0950A5D36D5E8D9A59859A8B6DF856E5663F7265C76E601842F6C81A1F004C906525384303E02D724532EE2C3F43C7A68FF6260569E8FC8737B5C2249957A4DEDD2346B42E827F84554CEF50127C277FBC8AE2E8BA83251EDC214901ED5E8D9A59859A8B601ED1533F612162875ECD9A6C639B01B4E70A05D1297E1BBCB5012B2E24CD356
X-C1DE0DAB: 0D63561A33F958A5005197FCD0D628565002B1117B3ED69666A65E0E56A076B4219207EC0A953D2C823CB91A9FED034534781492E4B8EEAD40033F67F4631E53C79554A2A72441328621D336A7BC284946AD531847A6065A535571D14F44ED41
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE191716CD42B3DD1D34C77DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D65975AE1F196E8B3DC000B10BB0268C06876BD1BF479DE7D762CD5306EAEFC6DE15C2E14C973FE5EEFBB8341EE9D5BE9A0A87B471FD01E97F1E8FF0695567FD45B2B713F1BC4F99390A52EE4E5D9E54FDA4F44A2BDFCEC9DBD804ABF6830182CDC9636A84B7A5BCCA8D5811D22EBD454E4C3FCF178C6DD14203
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4ZrlAo0bq3TDyw5v+G6YiroYwNUiijHf5v68=
X-Mailru-Sender: E1CFCB4D1F3EBECA541704509DC0FDC1E9EDDB10845911D697B151A33FA7A9F8BD6C401E85B9F54B9D11512521FA2DACA380E1AB6F18EF3C36773246895E55FA9D3C0FC19ADF43C995A95F68073296690E1AB2D99AE2B533153A224C10D7E649D17C839FB7CE59BD3DDE9B364B0DF289AE208404248635DF
X-Mras: Ok
Received-SPF: pass client-ip=89.221.237.177; envelope-from=domestos48@mail.ru;
 helo=send82.i.mail.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, SPF_HELO_PASS=-0.001,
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
Reply-to:  Dmitry Kokorev <domestos48@mail.ru>
From:  Dmitry Kokorev via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The IOTINVAL.GVMA command with GV=1 and AV=1 expects a Guest Physical
Address to invalidate cache entries. But the IOATC cache only stores
IOVA and the final physical address, not the GPA in between. So when
QEMU tries to match the GPA from the command, it compares it against
IOVA in the cache, which never matches. The cache entry stays valid,
and DMA keeps using the old physical address even after the guest
updates its G-stage page tables. This is issue #3574.

The fix adds a GPA field to the cache entry. For nested translation,
the GPA is saved when switching from S-stage to G-stage. For G-stage
only translation, the GPA is just the IOVA since they are the same.
Now IOTINVAL.GVMA with GV=1 and AV=1 matches entries by GSCID and
GPA instead of IOVA. The invalidation applies to both VG and VN tags,
so both G-stage only and nested entries are cleared. IOTINVAL.VMA
still uses IOVA as before.

A new test `gvma-nested` sets up nested translation, runs DMA to fill
the cache, changes the G-stage page table so the same GPA points to a
new physical address, sends IOTINVAL.GVMA with GV=1 and AV=1, then
runs DMA again and checks that the new physical address is used.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3574
Signed-off-by: Dmitry Kokorev <domestos48@mail.ru>
---
 hw/riscv/riscv-iommu.c         |  88 +++++++++++++-----------
 tests/qtest/iommu-riscv-test.c | 118 +++++++++++++++++++++++++++++++++
 2 files changed, 168 insertions(+), 38 deletions(-)

diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 0e6970773a..74c5234bff 100644
--- a/hw/riscv/riscv-iommu.c
+++ b/hw/riscv/riscv-iommu.c
@@ -56,19 +56,20 @@ struct RISCVIOMMUSpace {
 };
 
 typedef enum RISCVIOMMUTransTag {
-    RISCV_IOMMU_TRANS_TAG_BY,  /* Bypass */
-    RISCV_IOMMU_TRANS_TAG_SS,  /* Single Stage */
-    RISCV_IOMMU_TRANS_TAG_VG,  /* G-stage only */
-    RISCV_IOMMU_TRANS_TAG_VN,  /* Nested translation */
+    RISCV_IOMMU_TRANS_TAG_BY = 0,  /* Bypass */
+    RISCV_IOMMU_TRANS_TAG_SS = 1,  /* Single Stage */
+    RISCV_IOMMU_TRANS_TAG_VG = 2,  /* G-stage only */
+    RISCV_IOMMU_TRANS_TAG_VN = 3,  /* Nested translation */
 } RISCVIOMMUTransTag;
 
 /* Address translation cache entry */
 struct RISCVIOMMUEntry {
-    RISCVIOMMUTransTag tag;     /* Translation Tag */
-    uint64_t iova:44;           /* IOVA Page Number */
-    uint64_t pscid:20;          /* Process Soft-Context identifier */
+    RISCVIOMMUTransTag tag:2;   /* Translation Tag */
     uint64_t phys:44;           /* Physical Page Number */
     uint64_t gscid:16;          /* Guest Soft-Context identifier */
+    uint64_t iova:44;           /* IOVA Page Number */
+    uint64_t pscid:20;          /* Process Soft-Context identifier */
+    uint64_t gpa:44;            /* Guest Physical Page Number */
     uint64_t perm:2;            /* IOMMU_RW flags */
 };
 
@@ -279,7 +280,7 @@ static hwaddr riscv_iommu_napot_page_mask(hwaddr ppn, hwaddr addr, hwaddr *out)
  * @return   : success or fault cause code.
  */
 static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
-    IOMMUTLBEntry *iotlb)
+    IOMMUTLBEntry *iotlb, hwaddr *gpa)
 {
     IOMMUAccessFlags trans_perm = IOMMU_NONE;
     dma_addr_t addr, base;
@@ -563,6 +564,7 @@ static int riscv_iommu_spa_fetch(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
 
             /* Continue with G-Stage translation? */
             if (!pass && en_g) {
+                *gpa = PPN_DOWN(base);
                 pass = G_STAGE;
                 addr = base;
                 base = gatp;
@@ -1646,7 +1648,6 @@ static gboolean riscv_iommu_iot_inval_gscid_pscid(gpointer key,
 }
 
 /* GV: 1 AV: 1 PSCV: 0 GVMA: 0 */
-/* GV: 1 AV: 1 GVMA: 1 */
 static gboolean riscv_iommu_iot_inval_gscid_iova(gpointer key,
                                                  gpointer value,
                                                  gpointer data)
@@ -1658,6 +1659,18 @@ static gboolean riscv_iommu_iot_inval_gscid_iova(gpointer key,
            iot->iova == arg->iova;
 }
 
+/* GV: 1 AV: 1 GVMA: 1 */
+static gboolean riscv_iommu_iot_inval_gscid_gpa(gpointer key,
+                                                gpointer value,
+                                                gpointer data)
+{
+    RISCVIOMMUEntry *iot = (RISCVIOMMUEntry *) value;
+    RISCVIOMMUEntry *arg = (RISCVIOMMUEntry *) data;
+    return iot->tag == arg->tag &&
+           iot->gscid == arg->gscid &&
+           iot->gpa == arg->gpa;
+}
+
 /* GV: 1 AV: 1 PSCV: 1 GVMA: 0 */
 static gboolean riscv_iommu_iot_inval_gscid_pscid_iova(gpointer key,
                                                        gpointer value,
@@ -1702,17 +1715,10 @@ static void riscv_iommu_iot_update(RISCVIOMMUState *s, RISCVIOMMUEntry *iot)
 }
 
 static void riscv_iommu_iot_inval(RISCVIOMMUState *s, GHRFunc func,
-    uint32_t gscid, uint32_t pscid, hwaddr iova, RISCVIOMMUTransTag transtag)
+                                  RISCVIOMMUEntry *key)
 {
-    RISCVIOMMUEntry key = {
-        .tag = transtag,
-        .gscid = gscid,
-        .pscid = pscid,
-        .iova  = PPN_DOWN(iova),
-    };
-
     qemu_mutex_lock(&s->iot_lock);
-    g_hash_table_foreach_remove(s->iot_cache, func, &key);
+    g_hash_table_foreach_remove(s->iot_cache, func, key);
     qemu_mutex_unlock(&s->iot_lock);
 }
 
@@ -1739,6 +1745,7 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
     bool enable_pid;
     bool enable_pri;
     hwaddr phys = 0;
+    hwaddr gpa = PPN_DOWN(iotlb->iova);
     int fault;
 
     riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU_HPMEVENT_URQ);
@@ -1776,7 +1783,7 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
     riscv_iommu_hpm_incr_ctr(s, ctx, RISCV_IOMMU_HPMEVENT_TLB_MISS);
 
     /* Translate using device directory / page table information. */
-    fault = riscv_iommu_spa_fetch(s, ctx, iotlb);
+    fault = riscv_iommu_spa_fetch(s, ctx, iotlb, &gpa);
 
     if (!fault && iotlb->target_as == &s->trap_as) {
         /* Do not cache trapped MSI translations */
@@ -1797,6 +1804,7 @@ static int riscv_iommu_translate(RISCVIOMMUState *s, RISCVIOMMUContext *ctx,
         iot->pscid = get_field(ctx->ta, RISCV_IOMMU_DC_TA_PSCID);
         iot->perm = iotlb->perm;
         iot->tag = transtag;
+        iot->gpa = gpa;
         qemu_mutex_lock(&s->iot_lock);
         riscv_iommu_iot_update(s, iot);
         qemu_mutex_unlock(&s->iot_lock);
@@ -2014,11 +2022,14 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
             bool gv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_GV);
             bool av = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_AV);
             bool pscv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_PSCV);
-            uint32_t gscid = get_field(cmd.dword0,
-                                       RISCV_IOMMU_CMD_IOTINVAL_GSCID);
-            uint32_t pscid = get_field(cmd.dword0,
-                                       RISCV_IOMMU_CMD_IOTINVAL_PSCID);
-            hwaddr iova = (cmd.dword1 << 2) & TARGET_PAGE_MASK;
+            RISCVIOMMUEntry key = {
+                .tag = RISCV_IOMMU_TRANS_TAG_VG,
+                .gscid = get_field(cmd.dword0,
+                                   RISCV_IOMMU_CMD_IOTINVAL_GSCID),
+                .pscid = get_field(cmd.dword0,
+                                   RISCV_IOMMU_CMD_IOTINVAL_PSCID),
+                .gpa   = PPN_DOWN((cmd.dword1 << 2) & TARGET_PAGE_MASK),
+            };
 
             if (pscv) {
                 /* illegal command arguments IOTINVAL.GVMA & PSCV == 1 */
@@ -2028,15 +2039,15 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
             iot_func = riscv_iommu_iot_inval_all;
 
             if (gv) {
-                iot_func = (av) ? riscv_iommu_iot_inval_gscid_iova :
+                iot_func = (av) ? riscv_iommu_iot_inval_gscid_gpa :
                               riscv_iommu_iot_inval_gscid;
             }
 
-            riscv_iommu_iot_inval(
-                s, iot_func, gscid, pscid, iova, RISCV_IOMMU_TRANS_TAG_VG);
+            riscv_iommu_iot_inval(s, iot_func, &key);
+
+            key.tag = RISCV_IOMMU_TRANS_TAG_VN;
+            riscv_iommu_iot_inval(s, iot_func, &key);
 
-            riscv_iommu_iot_inval(
-                s, iot_func, gscid, pscid, iova, RISCV_IOMMU_TRANS_TAG_VN);
             break;
         }
 
@@ -2046,15 +2057,16 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
             bool gv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_GV);
             bool av = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_AV);
             bool pscv = !!(cmd.dword0 & RISCV_IOMMU_CMD_IOTINVAL_PSCV);
-            uint32_t gscid = get_field(cmd.dword0,
-                                       RISCV_IOMMU_CMD_IOTINVAL_GSCID);
-            uint32_t pscid = get_field(cmd.dword0,
-                                       RISCV_IOMMU_CMD_IOTINVAL_PSCID);
-            hwaddr iova = (cmd.dword1 << 2) & TARGET_PAGE_MASK;
-            RISCVIOMMUTransTag transtag;
+            RISCVIOMMUEntry key = {
+                .gscid = get_field(cmd.dword0,
+                                   RISCV_IOMMU_CMD_IOTINVAL_GSCID),
+                .iova = PPN_DOWN((cmd.dword1 << 2) & TARGET_PAGE_MASK),
+                .pscid = get_field(cmd.dword0,
+                                   RISCV_IOMMU_CMD_IOTINVAL_PSCID),
+            };
 
             if (gv) {
-                transtag = RISCV_IOMMU_TRANS_TAG_VN;
+                key.tag = RISCV_IOMMU_TRANS_TAG_VN;
                 if (pscv) {
                     iot_func = (av) ? riscv_iommu_iot_inval_gscid_pscid_iova :
                                   riscv_iommu_iot_inval_gscid_pscid;
@@ -2063,7 +2075,7 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
                                   riscv_iommu_iot_inval_gscid;
                 }
             } else {
-                transtag = RISCV_IOMMU_TRANS_TAG_SS;
+                key.tag = RISCV_IOMMU_TRANS_TAG_SS;
                 if (pscv) {
                     iot_func = (av) ? riscv_iommu_iot_inval_pscid_iova :
                                   riscv_iommu_iot_inval_pscid;
@@ -2073,7 +2085,7 @@ static void riscv_iommu_process_cq_tail(RISCVIOMMUState *s)
                 }
             }
 
-            riscv_iommu_iot_inval(s, iot_func, gscid, pscid, iova, transtag);
+            riscv_iommu_iot_inval(s, iot_func, &key);
             break;
         }
 
diff --git a/tests/qtest/iommu-riscv-test.c b/tests/qtest/iommu-riscv-test.c
index 1cd753c4f2..09b7024e1c 100644
--- a/tests/qtest/iommu-riscv-test.c
+++ b/tests/qtest/iommu-riscv-test.c
@@ -15,6 +15,7 @@
 #include "hw/misc/iommu-testdev.h"
 #include "hw/riscv/riscv-iommu-bits.h"
 #include "libqos/qos-riscv-iommu.h"
+#include "libqos/qos-iommu-testdev.h"
 #include "libqos/riscv-iommu.h"
 
 #define DMA_LEN           4
@@ -328,6 +329,119 @@ static void test_riscv_iommu_nested(void)
     run_riscv_iommu_translation(&cfg);
 }
 
+static void riscv_iommu_iotinval_gvma(RiscvIommuTestState *state,
+                                      uint64_t gscid, uint64_t gpa)
+{
+    struct riscv_iommu_command iot_inval = { 0 };
+    struct riscv_iommu_command iofence = { 0 };
+
+    uint64_t cq_base = QRIOMMU_SPACE_OFFS + QRIOMMU_CQ_BASE_ADDR;
+    uint32_t cq_mask = QRIOMMU_QUEUE_ENTRIES - 1;
+    uint32_t cqt;
+    uint32_t cqh;
+    uint32_t new_cqt;
+    uint32_t iofence_index;
+
+    gint64 deadline;
+
+    cqt = qtest_readl(state->qts,
+                      state->iommu_base + RISCV_IOMMU_REG_CQT) & cq_mask;
+    cqh = qtest_readl(state->qts,
+                      state->iommu_base + RISCV_IOMMU_REG_CQH) & cq_mask;
+    g_assert_cmpuint(cqh, ==, cqt);
+
+    new_cqt = (cqt + 2) & cq_mask;
+
+    iot_inval.dword0 =
+        RISCV_IOMMU_CMD_IOTINVAL_OPCODE |
+        (RISCV_IOMMU_CMD_IOTINVAL_FUNC_GVMA << 7) |
+        RISCV_IOMMU_CMD_IOTINVAL_AV |
+        RISCV_IOMMU_CMD_IOTINVAL_GV |
+        (gscid << 44);
+    iot_inval.dword1 = (gpa >> 12) << 10;
+
+    qtest_bufwrite(state->qts,
+                   cq_base + (uint64_t)cqt * QRIOMMU_CQ_ENTRY_SIZE,
+                   &iot_inval,
+                   QRIOMMU_CQ_ENTRY_SIZE);
+
+    iofence.dword0 =
+        RISCV_IOMMU_CMD_IOFENCE_OPCODE |
+        RISCV_IOMMU_CMD_IOFENCE_FUNC_C << 7;
+
+    iofence_index = (cqt + 1) & cq_mask;
+
+    qtest_bufwrite(state->qts,
+                   cq_base + iofence_index * QRIOMMU_CQ_ENTRY_SIZE,
+                   &iofence,
+                   QRIOMMU_CQ_ENTRY_SIZE);
+
+    qtest_writel(state->qts, state->iommu_base + RISCV_IOMMU_REG_CQT, new_cqt);
+
+    deadline = g_get_monotonic_time() + 2 * G_TIME_SPAN_SECOND;
+
+    for (; cqh != new_cqt;) {
+        qtest_clock_step(state->qts, 100);
+        g_assert_cmpuint(g_get_monotonic_time(), <, deadline);
+
+        cqh = qtest_readl(state->qts,
+                          state->iommu_base + RISCV_IOMMU_REG_CQH) & cq_mask;
+    }
+}
+
+static void test_riscv_iommu_gvma_nested(void)
+{
+    RiscvIommuTestState state = { 0 };
+
+    uint32_t result;
+    uint64_t iova = QRIOMMU_IOVA;
+    uint64_t gpa = QRIOMMU_L2_PTE_VAL;
+    uint64_t offset = iova & 0xfff;
+    uint64_t old_spa = QRIOMMU_SPACE_OFFS + QRIOMMU_L2_PTE_VAL + offset;
+    uint64_t new_spa = QRIOMMU_SPACE_OFFS +
+                       QRIOMMU_L2_PTE_VAL + 0x5000 + offset;
+
+    uint64_t pte_index = (gpa >> 12) & 0x1ff;
+    uint64_t pte_addr = QRIOMMU_SPACE_OFFS + QRIOMMU_G_L1_PTE_VAL +
+        pte_index * sizeof(uint64_t);
+    uint64_t new_pte_val = ((new_spa >> 12) << 10) | QRIOMMU_LEAF_PTE_RW_MASK;
+
+    if (!riscv_iommu_test_setup(&state)) {
+        return;
+    }
+
+    riscv_iommu_check(state.qts, state.iommu_base, QRIOMMU_TM_NESTED);
+
+    result = qriommu_build_translation(
+                       state.qts, QRIOMMU_TM_NESTED,
+                       state.testdev->devfn);
+    g_assert_cmpuint(result, ==, 0);
+
+    qriommu_program_regs(state.qts, state.iommu_base);
+
+    qtest_memset(state.qts, old_spa, 0, DMA_LEN);
+    qtest_memset(state.qts, new_spa, 0, DMA_LEN);
+
+    result = qos_iommu_testdev_trigger_dma(
+            state.testdev, state.testdev_bar,
+            iova, old_spa, DMA_LEN, 0
+    );
+    g_assert_cmpuint(result, ==, 0);
+
+    qtest_writeq(state.qts, pte_addr, new_pte_val);
+    g_assert_cmphex(qtest_readq(state.qts, pte_addr), ==, new_pte_val);
+
+    riscv_iommu_iotinval_gvma(&state, 0, gpa);
+
+    result = qos_iommu_testdev_trigger_dma(
+            state.testdev, state.testdev_bar,
+            iova, new_spa, DMA_LEN, 0
+    );
+    g_assert_cmpuint(result, ==, 0);
+
+    riscv_iommu_test_teardown(&state);
+}
+
 static void riscv_iommu_dbg_map_leaf(QTestState *qts, uint64_t l1_pa,
                                     uint64_t l2_pa, uint64_t va, uint64_t pa,
                                     uint64_t page_size)
@@ -462,6 +576,10 @@ int main(int argc, char **argv)
                    test_riscv_iommu_g_stage_only);
     qtest_add_func("/iommu-testdev/translation/ns-nested",
                    test_riscv_iommu_nested);
+
+    qtest_add_func("/iommu-testdev/invalidation/gvma-nested",
+                   test_riscv_iommu_gvma_nested);
+
     for (unsigned i = 0; i < G_N_ELEMENTS(debug_tests); i++) {
         g_autofree char *path = g_strdup_printf("/iommu-testdev/debug/%s",
                                                debug_tests[i].name);
-- 
2.56.1


