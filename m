Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90E6606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OyUGVft6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h11u86ax
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48V-0002bd-Od; Tue, 08 Dec 2026 17:58:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48U-0002bD-84
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:14 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48S-0000p2-A0
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:13 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkEo43325695
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=8JFgSbrOrd1
 u64TnOj+On3ye44sJePTKmQFCghApAxE=; b=OyUGVft6fNZ0srO6/49MY5I64lS
 J6N7/TexzPuCKTUmNW0hvlFPXbWdB69SrF5+FHyolcPjfTsSfaup1AkueLWUcExU
 jWq0xcg6RceSjSSKTjkiVmODDygLVk+Zf0TqOhmVgkR7okXCvYxN3mg2FXGvyOuB
 oKjwGH5/KjR6fiplSrboYE3kBWYKZJfRq+J3NcU5P3VzRtCwfGXoF76Raj7t1vR+
 qnY2aGS3uBYNeAvFjk59w/+tvV43qaahQJdk2POQFrnaRtSAtsDdJU8+88VKerno
 iWaji6xxJnUWI53RzVXKoiauCNfq6KPaXiA46ddsqTzKE61GUVsJ8tOMNrQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh0kdu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:10 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3869accaac2so333730eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770690; x=1797375490; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8JFgSbrOrd1u64TnOj+On3ye44sJePTKmQFCghApAxE=;
 b=h11u86axfTwRK/4/diODXn8TLXeac5oUjNwP7L9gYxzmXBJ8NJYMjeuW+j6nRd10XH
 AMpT8CnpjzgpG+CtEz8wMDHXuyOo6faq3n06+KylI2j/PVlQ2zyOoQkqRI3Rbs82LIsC
 054Ye66r6ikGk/XK4vSGRwSnI+5ISGjlCO5P3VcB2LsXK/QEOjVVkOAyOYkDiHY5lqO5
 Jf08zb8iw5A2LpRKTM/eeOhE1Oc69/b2aRehK3/H3h7u3sG6SuDC2Gd2ckcl6TVaxj6p
 9v+UI3vF3bX4mef862fsXhDXy8/biYzMHOMl3zsiwwt0qtzp/JOJbexPuw2iTgjz4h7T
 k8Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770690; x=1797375490;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8JFgSbrOrd1u64TnOj+On3ye44sJePTKmQFCghApAxE=;
 b=vFXUIMH44ETmeBXtMCSv7zoL3xIurJPFCfpUo+bHChJcZn0E6edtF0xB834Fk1Isdm
 v7HLJz0wj4Yl/GrXkzT7H5x4D80NEz05x6DeSroSK3SebW3XavgKi1pVnyLvEeK0XdzH
 9bfcl0miD69jt107l1Wi6KZJdMYo8atqfO598a+02g8CiABHuLbMogKGNkePTKdrdzmJ
 DsLwIQYoYIQFjUTDOVaIz1vjApTH878ufwQ56EM3ljWJEyFnYYDcGCDGor72fE7aHP84
 8qIphk6vsrcUrKHkpuuFGa5u8LFxYIBs1cSTrt/R3RGrbxOvNMrBt/tqQBmX0FMhj6Og
 0AKw==
X-Gm-Message-State: AB4q+uH/DjNZ4gRgmxzZKS4e9wYPRno9mnx2y2GXyIViJEk9FavNdMGV
 +3jgXQ0dCZfczeiZpWRffdma41FqWOWmqVCkcstg4SUbqMN8lRztoQEWBJLzbqCrarurodfn6wX
 pEQcDutIULx+D4QczWSVVGAapOgn0jrD160opaTUd16z+YlOXZPUG2AymJRd8+RpQTw==
X-Gm-Gg: AZFdTZdH9Svv/D2WYXBqvtc0y+31jWpo3UegbbGw1vrbjyxhBDGm7ZK6fYJxF1++LXo
 Rd8Xa+BHYR/VME/XeubSwPODM/w6IB+mgBCKGSDnofRdl4C+nSpiQn4+rNpYbxM/NO2uHzVGBGt
 uMj21F4DuKrZtg0vQxnoYI3fkzQmV7X/A/IUgW0DnTnYPDV6403LtukF7gu34fHbTyDiiydnhkC
 rj8sz+QQ46dfP3/I19dpAuagwWP8Pu1Zn+jRSVSGF6Wc3JlmhK8sHa/SQQv7qrUMZoKawdRNLh5
 LGQ5rS1JrlwwfiiUan8PAmhU9/hriUQzX5MC24vrs5Zqvc5kZcKRxOepsZTL7n4pcOGP8gf2M+0
 ihGlzNbYxEL05ykN+tmfSphbaFIIeHXCM4z3EgAxYKpbEjlRBEhZh5OvAWm+wHhnPV6X9JcSrbV
 WHrs/Ri9gnE4nkqoAdKkPM7AKxyqubr8aoyA==
X-Received: by 2002:a05:7300:d944:b0:386:1901:d994 with SMTP id
 5a478bee46e88-389bc331325mr800486eec.5.1796770689668; 
 Tue, 08 Dec 2026 14:58:09 -0800 (PST)
X-Received: by 2002:a05:7300:d944:b0:386:1901:d994 with SMTP id
 5a478bee46e88-389bc331325mr800457eec.5.1796770688993; 
 Tue, 08 Dec 2026 14:58:08 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:08 -0800 (PST)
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
Subject: [PATCH 01/15] hw/dma/k230_gsdma: use own AddressSpace for DMA
Date: Tue,  8 Dec 2026 15:57:47 -0700
Message-ID: <20261208225801.1458801-2-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX3Nt+PYXBpHla
 7rh/e/8E2OLLD5oQdDyrnEiAiQtr4eelLgtrkdk2tY11T4UCsJy3BjEfz3WnLioBowO8+XLMz7V
 sLSSIu3giriHK0gQjpdoHnhKRl8r0YBrdXN+qlbTcL0wkHtHdHvHsZVLNWo6BY1pGkq9FuyGZUw
 aLl53LBmGWzHU7ukokjrdpi5aB3rup/h7XXz1Ja8H9+xoZLOwCE+Qw9lPmaTz2xY2VcjcKIhKzA
 5cbPsq2i2uv2QVqjPJvg5DcyFc9ULU8d9EzvObFlA/ff1ndefC7Wz83Y+TcgdcoreWs+bipfHFP
 7AIxt1MUAqINR/x8z7O8Te3oDP3UNxshzgPLbTnNCgXqakQo5YIwHY3e5YA+STLWwqmqH/JS0O1
 1GzQmvHjAiMTnz8uV8my3ky1JwmJKMAbJvCDav0cGAhBEmpoo71Ld9mQA9d4OaND4ZrqpFOakp5
 rT3O2pTBtp7JE0e37fA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXytmTFUSNd8+F
 q1YWh+PfjqRQAz+prAAQlITKPxCyuPzGa/TpsT39hT7HiurYLJKYw++3bBdgLRxmaVEyl4FqYzi
 GysMt7cRORzkD19urMw/eLYaeeMHfQY=
X-Proofpoint-GUID: T9k6aXnYpqUqXTxenlV5CMV3pv6WjLzL
X-Proofpoint-ORIG-GUID: T9k6aXnYpqUqXTxenlV5CMV3pv6WjLzL
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b188b82 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=W1EdII_2t_ZLNVlA7d8A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080084
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
 hw/dma/k230_gsdma.c         | 29 ++++++++++++++++++++---------
 include/hw/dma/k230_gsdma.h |  1 +
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/hw/dma/k230_gsdma.c b/hw/dma/k230_gsdma.c
index bd6db9e64d2..27e0f464945 100644
--- a/hw/dma/k230_gsdma.c
+++ b/hw/dma/k230_gsdma.c
@@ -30,9 +30,10 @@ static bool k230_gsdma_decomp_enabled(K230GSDMAState *s)
     return !!(s->channels[0].cfg & K230_GSDMA_CH0_CFG_DECOMP_CTRL_EN);
 }
 
-static bool k230_gsdma_read_sdma_llt(hwaddr addr, K230GSDMALLT *llt)
+static bool k230_gsdma_read_sdma_llt(K230GSDMAState *s, hwaddr addr,
+                                     K230GSDMALLT *llt)
 {
-    bool ok = address_space_read(&address_space_memory, addr,
+    bool ok = address_space_read(&s->dma_as, addr,
                                  MEMTXATTRS_UNSPECIFIED, llt,
                                  sizeof(*llt)) == MEMTX_OK;
 
@@ -87,7 +88,8 @@ static void k230_gsdma_convert_endian(uint8_t *buf, uint32_t len, uint32_t cfg)
     }
 }
 
-static bool k230_gsdma_transfer_llt(K230GSDMAChannel *c, const K230GSDMALLT *llt)
+static bool k230_gsdma_transfer_llt(K230GSDMAState *s, K230GSDMAChannel *c,
+                                    const K230GSDMALLT *llt)
 {
     uint32_t llt_cfg = le32_to_cpu(llt->cfg);
     hwaddr src = le32_to_cpu(llt->src_addr);
@@ -125,7 +127,7 @@ static bool k230_gsdma_transfer_llt(K230GSDMAChannel *c, const K230GSDMALLT *llt
                 for (j = 0; j < chunk; j++) {
                     buf[j] = fill[j % fill_len];
                 }
-            } else if (address_space_read(&address_space_memory, line_src,
+            } else if (address_space_read(&s->dma_as, line_src,
                                           MEMTXATTRS_UNSPECIFIED, buf,
                                           chunk) != MEMTX_OK) {
                 return false;
@@ -133,7 +135,7 @@ static bool k230_gsdma_transfer_llt(K230GSDMAChannel *c, const K230GSDMALLT *llt
 
             k230_gsdma_convert_endian(buf, chunk, c->cfg);
 
-            if (address_space_write(&address_space_memory, line_dst,
+            if (address_space_write(&s->dma_as, line_dst,
                                     MEMTXATTRS_UNSPECIFIED, buf,
                                     chunk) != MEMTX_OK) {
                 return false;
@@ -191,7 +193,7 @@ static void k230_gsdma_run_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr)
         uint32_t cfg;
         hwaddr next;
 
-        if (!k230_gsdma_read_sdma_llt(addr, &llt)) {
+        if (!k230_gsdma_read_sdma_llt(s, addr, &llt)) {
             k230_gsdma_sdma_set_idle(c);
             return;
         }
@@ -200,7 +202,7 @@ static void k230_gsdma_run_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr)
         next = le32_to_cpu(llt.next_llt_addr);
         c->current_llt = addr;
 
-        if (!k230_gsdma_transfer_llt(c, &llt)) {
+        if (!k230_gsdma_transfer_llt(s, c, &llt)) {
             k230_gsdma_sdma_set_idle(c);
             return;
         }
@@ -233,7 +235,7 @@ static void k230_gsdma_step_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr
     uint32_t cfg;
     hwaddr next;
 
-    if (!addr || !k230_gsdma_read_sdma_llt(addr, &llt)) {
+    if (!addr || !k230_gsdma_read_sdma_llt(s, addr, &llt)) {
         k230_gsdma_sdma_set_idle(c);
         return;
     }
@@ -245,7 +247,7 @@ static void k230_gsdma_step_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr
     c->status &= ~K230_GSDMA_SDMA_STATUS_PAUSE;
     c->current_llt = addr;
 
-    if (!k230_gsdma_transfer_llt(c, &llt)) {
+    if (!k230_gsdma_transfer_llt(s, c, &llt)) {
         k230_gsdma_sdma_set_idle(c);
         return;
     }
@@ -519,18 +521,27 @@ static void k230_gsdma_realize(DeviceState *dev, Error **errp)
                           TYPE_K230_GSDMA, K230_GSDMA_MMIO_SIZE);
     sysbus_init_mmio(sbd, &s->iomem);
     sysbus_init_irq(sbd, &s->irq);
+    address_space_init(&s->dma_as, get_system_memory(), "k230-gsdma");
     qdev_init_gpio_in(DEVICE(dev), k230_gsdma_handle_signal,
                       K230_GSDMA_NUM_GPIOS_IN);
     qdev_init_gpio_out(DEVICE(dev), s->handshake_out,
                        K230_GSDMA_NUM_GPIOS_OUT);
 }
 
+static void k230_gsdma_unrealize(DeviceState *dev)
+{
+    K230GSDMAState *s = K230_GSDMA(dev);
+
+    address_space_destroy(&s->dma_as);
+}
+
 static void k230_gsdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = k230_gsdma_realize;
+    dc->unrealize = k230_gsdma_unrealize;
     rc->phases.hold = k230_gsdma_reset_hold;
     dc->vmsd = &vmstate_k230_gsdma;
     dc->desc = "Kendryte K230 GSDMA";
diff --git a/include/hw/dma/k230_gsdma.h b/include/hw/dma/k230_gsdma.h
index 629cce29f82..c6f90dfff63 100644
--- a/include/hw/dma/k230_gsdma.h
+++ b/include/hw/dma/k230_gsdma.h
@@ -115,6 +115,7 @@ struct K230GSDMAState {
     SysBusDevice parent_obj;
 
     MemoryRegion iomem;
+    AddressSpace dma_as;
     qemu_irq irq;
     qemu_irq handshake_out[K230_GSDMA_NUM_GPIOS_OUT];
 
-- 
2.47.3


