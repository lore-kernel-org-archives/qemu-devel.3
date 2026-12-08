Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62634606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=plubYtrj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBuDUnkC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48Z-0002dQ-Hu; Tue, 08 Dec 2026 17:58:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48X-0002cP-Fu
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48V-0000pY-KK
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:17 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kjsqb025397
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=f8dgDTI7eMx
 wM6XKxC/pEvROiwsp9/aM5woRhxX7/88=; b=plubYtrjI57w6pUG90wcDu0h9m/
 YdgP7XE7IgYq/W+pKuEvUQJNRlhwgSyU6Rt89fkOs+v8wucnzxYEDwSh17FNpqpP
 KdiYkGbVX+L1OFPcctaGy94NqfgyUSry9hXR+gKNFpJFy0Y2GQBQvzqK7DRA/7YU
 sBv2Bsg+NF0AqZFwC1+NWWKl+qQ9AWdhPwNNMBLHgQtIDXSRblO/DUHZZzE8Wm+d
 6ehzdNyR6nxwaYCpQdAYLjzzJSrQUVyj//TE+99852d7a8ahfVJXM6dQRd5lrDUn
 TuB4CeisnZ3VD98VffXSDJFefKv8nBoEQaFavzSlAg0iqpNuMHaOlCnaRfQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer8kcp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:14 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b56c696405so938810c88.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770693; x=1797375493; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f8dgDTI7eMxwM6XKxC/pEvROiwsp9/aM5woRhxX7/88=;
 b=aBuDUnkC1C1DIgY6sUpXEXiTn552soLdMFGJ2miwRvp15+dizQQPgMGq9EAwKXOLDe
 8V9QZNm7qLBblS96FpcrPVjpmbLxJ4k4ENLm1+P5rsaaHN5ET5Wvs0WpLfmVCX/Wjd2z
 UZnacJgt4/SH472tp6cl3tb2woZXPChwMK7gZYTdLoloCnUAX8G9Ia+bpMrwVfJCgoAU
 y/sS5z9CQv9xmNYcr4t+jGJ6/VatT1G4hYw6xyAYGbOZeN/q4S5XwIHvTzXEWtg0s3xS
 NhWOP7/2JZLtE++uNW2S1H51sulDOEUgSKFYuV7dXr/bQrRigVfNFr/GfWoDVE8bP7OH
 Pp3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770693; x=1797375493;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f8dgDTI7eMxwM6XKxC/pEvROiwsp9/aM5woRhxX7/88=;
 b=M55ibuwSiBGdWVi/3W9qGqebbGOKeuxqagSrwDNv4s4Rt9roxhZ/VWrd4RtD/jXojd
 aNns0FFRKz5hKigWk5rWGyP8cnwpX11i98j5t77+BTn9hq2IhkZipIcZNXsn9gQ5eBZa
 QZn1r+FvMUiiz7KmjMjefYus9kmYjNbzFxlCkZxQqloV2djJcKBHJe3MdAqIxdmRgwWD
 MJU6uZ1KHE0k99vGz/5pJ+eCmjrqf/xj86jqvJuZVY57A21FxTNYlmvhMEichoLImjRY
 FfVuHPSvGYYfSrpoyh2IHLrsHsSjSke/VELnpJY8NQrnplvJBNJ9ktn0AjDbGW2cvive
 b9rw==
X-Gm-Message-State: APuU4Z9vQuHyqXbE/XdGc2shD9YC3LZ1TGm2ytHQ6eMMM7vCLeGPRRXS
 jESvy3+LAKS1FHk1/mQHY3rsfRAnIm3dIEizSqUZKsztFRGGEN8M1GRX7yAo7tMisgyhCNyFCst
 NxJRiElj7um9v4IHGTMzbMe1SHnMtEbiaJ1DHBqQE0MnnBNEYdaJ27yOrBH+6baYeNg==
X-Gm-Gg: AZFdTZf7ToSQD1XSsZLNhAe2mSvMxB7D1S5FxMjrQdVyR/YLkO0iAFL+77feZybPI1D
 0+697J3W2v/+CR+p3zoIwa8GExlWOrfj2K3ziQpztzylsDAlqxNg/ncu0DUeXF+lYp5tz2ggvr/
 8gL6MRLauIX0+6OXmvm63vuA+73O3h0FFSkgtpsOLDvsYkx7A9jpZuGuURDUsJcfEVFShoaDkC8
 HlbpAjo2lOwkN2HAXRb0U9ssdCsQlgswI+vNluD57TI0Ksp8PW3sdWw6sINR7cmSMhC7y0XEgiE
 0hj8EkunHB+n/kokki1IWIxzx1W4DHhZjxDkm0Z2l+dpkyXD/XCF4jUfzvCqD6pBVtxFpIqOqWd
 YMOr/lCAKE0P0I04GSl0CWt3qTG3ujVgQTp6YMMDTTu3sPkpNqOg/frLoXGWaZQcIpqBUShnMQ1
 s+9/40ijG52tAezN/Q0lmdbXA819FlF1C/Ag==
X-Received: by 2002:a05:701a:cc91:20b0:15a:2b63:a0cb with SMTP id
 a92af1059eb24-1b5fe87166bmr562541c88.13.1796770693463; 
 Tue, 08 Dec 2026 14:58:13 -0800 (PST)
X-Received: by 2002:a05:701a:cc91:20b0:15a:2b63:a0cb with SMTP id
 a92af1059eb24-1b5fe87166bmr562520c88.13.1796770692891; 
 Tue, 08 Dec 2026 14:58:12 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:12 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH 04/15] hw/dma/xlnx_dpdma: use own AddressSpace for DMA
Date: Tue,  8 Dec 2026 15:57:50 -0700
Message-ID: <20261208225801.1458801-5-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXyJzjrtTbajcG
 681LIwC44Ltd0ZB+WJNqaJWtmQAXahoDtvVDduqZpaISG7mjqL0dnqK9oDFmZ4lCcm1eSZ8//Vc
 MS81jpIjUik8eLIS+RD+ngcZxs0mzR5YKtLZpH4vgzC96QUV2nsit36Dpsihd+JWXei7LH1h4gj
 NNg5+T+AktkTk0FS+so9/NqEuAjgVVFeWmAPeR3q38Y3YxI2ahBMLR4DU1+PBYD6ubkDuuwB8YU
 x3vrUS5qgMkrBTxLI1t+qHibwORgbPLlY/o7A4AdEDQEvBUy2Wlw/esbEESLWdJlQlfxdoJynjP
 iB6JyyX8+Xjgu9T+QX2dxaKZbFasD67uu1gUgBv2L6nZz/0FJmm1PZ7rFlSCbBPG+C99znzIugz
 UBq2j2JJo8qFIyB3Rp+qkpwAqvl079oDvdJ+BPF9wCe/QhdMHoms1B539r+FsGb1vLG65Jpjquw
 +XV2GceDGQwaTygzrgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX7Zje/wj+flJX
 L435SlH22BPSEipbxNpnnN3n5/kpy+XyN5dx75wxC4GunRPPHEnqDJutvm99F6tzKeIdCDQQ6L+
 suDNM665s9H5B/JcO3dloFa0KjOPxYQ=
X-Proofpoint-ORIG-GUID: xRzRp1yDV2dyvAZGfXNkOlaYTLjuJXKn
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b188b86 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=H_gLjvAXhyGH8hfbaGcA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: xRzRp1yDV2dyvAZGfXNkOlaYTLjuJXKn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080084
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

Replace global address_space_memory with a private address space,
created from system memory.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/xlnx_dpdma.c         | 29 +++++++++++++++++++++++------
 include/hw/dma/xlnx_dpdma.h |  1 +
 2 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
index 9d8e7593698..b024de6bd31 100644
--- a/hw/dma/xlnx_dpdma.c
+++ b/hw/dma/xlnx_dpdma.c
@@ -576,6 +576,20 @@ static void xlnx_dpdma_init(Object *obj)
     sysbus_init_irq(sbd, &s->irq);
 }
 
+static void xlnx_dpdma_realize(DeviceState *dev, Error **errp)
+{
+    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+
+    address_space_init(&s->dma_as, get_system_memory(), "xlnx-dpdma");
+}
+
+static void xlnx_dpdma_unrealize(DeviceState *dev)
+{
+    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+
+    address_space_destroy(&s->dma_as);
+}
+
 static void xlnx_dpdma_reset(DeviceState *dev)
 {
     XlnxDPDMAState *s = XLNX_DPDMA(dev);
@@ -598,6 +612,8 @@ static void xlnx_dpdma_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
 
+    dc->realize = xlnx_dpdma_realize;
+    dc->unrealize = xlnx_dpdma_unrealize;
     dc->vmsd = &vmstate_xlnx_dpdma;
     device_class_set_legacy_reset(dc, xlnx_dpdma_reset);
 }
@@ -619,7 +635,7 @@ static MemTxResult xlnx_dpdma_read_descriptor(XlnxDPDMAState *s,
                                               uint64_t desc_addr,
                                               DPDMADescriptor *desc)
 {
-    MemTxResult res = dma_memory_read(&address_space_memory, desc_addr,
+    MemTxResult res = dma_memory_read(&s->dma_as, desc_addr,
                                       desc, sizeof(DPDMADescriptor),
                                       MEMTXATTRS_UNSPECIFIED);
     if (res) {
@@ -647,7 +663,8 @@ static MemTxResult xlnx_dpdma_read_descriptor(XlnxDPDMAState *s,
     return res;
 }
 
-static MemTxResult xlnx_dpdma_write_descriptor(uint64_t desc_addr,
+static MemTxResult xlnx_dpdma_write_descriptor(XlnxDPDMAState *s,
+                                               uint64_t desc_addr,
                                                DPDMADescriptor *desc)
 {
     DPDMADescriptor tmp_desc = *desc;
@@ -670,7 +687,7 @@ static MemTxResult xlnx_dpdma_write_descriptor(uint64_t desc_addr,
     tmp_desc.source_address5 = cpu_to_le32(tmp_desc.source_address5);
     tmp_desc.crc = cpu_to_le32(tmp_desc.crc);
 
-    return dma_memory_write(&address_space_memory, desc_addr, &tmp_desc,
+    return dma_memory_write(&s->dma_as, desc_addr, &tmp_desc,
                             sizeof(DPDMADescriptor), MEMTXATTRS_UNSPECIFIED);
 }
 
@@ -772,7 +789,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
             if (xlnx_dpdma_desc_is_contiguous(&desc)) {
                 source_addr[0] = xlnx_dpdma_desc_get_source_address(&desc, 0);
                 while (transfer_len != 0) {
-                    if (dma_memory_read(&address_space_memory,
+                    if (dma_memory_read(&s->dma_as,
                                         source_addr[0],
                                         &s->data[channel][ptr],
                                         line_size,
@@ -801,7 +818,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
                     size_t fragment_len = DPDMA_FRAG_MAX_SZ
                                     - (source_addr[frag] % DPDMA_FRAG_MAX_SZ);
 
-                    if (dma_memory_read(&address_space_memory,
+                    if (dma_memory_read(&s->dma_as,
                                         source_addr[frag],
                                         &(s->data[channel][ptr]),
                                         fragment_len,
@@ -823,7 +840,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
             /* The descriptor need to be updated when it's completed. */
             DPRINTF("update the descriptor with the done flag set.\n");
             xlnx_dpdma_desc_set_done(&desc);
-            if (xlnx_dpdma_write_descriptor(desc_addr, &desc)) {
+            if (xlnx_dpdma_write_descriptor(s, desc_addr, &desc)) {
                 DPRINTF("Can't write the descriptor.\n");
                 /* TODO: check hardware behaviour for memory write failure */
             }
diff --git a/include/hw/dma/xlnx_dpdma.h b/include/hw/dma/xlnx_dpdma.h
index 0fc24e23ad3..b9027b2a4c7 100644
--- a/include/hw/dma/xlnx_dpdma.h
+++ b/include/hw/dma/xlnx_dpdma.h
@@ -36,6 +36,7 @@ struct XlnxDPDMAState {
     SysBusDevice parent_obj;
     /*< public >*/
     MemoryRegion iomem;
+    AddressSpace dma_as;
     uint32_t registers[XLNX_DPDMA_REG_ARRAY_SIZE];
     uint8_t *data[6];
     uint64_t datalen[6];
-- 
2.47.3


