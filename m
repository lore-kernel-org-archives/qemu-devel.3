Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91525606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ic9XAPad;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GI7HUx6K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBD-0006NH-75; Wed, 16 Dec 2026 18:13:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBB-0006LF-0W
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyB8-00026b-87
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:00 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6hQk1238521
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MUfXbBrIcNBNU01g4n2Ce6yCOVLMCy9yfHG6+xEDQNA=; b=Ic9XAPadFIxfxlDC
 ixYaLkoNecpPasIwZ4AIm+6O6P3UQDBMSXVs+XpLGOfwmwayzPM+jXtcEqeTSjys
 QmCXgcyoZVNQveWEFgvNy3hpFXrL4lW6gJUZNiEHJ9awp9UyU465pkOp0hMWc/2f
 RIwyiVVsDVxKsGiCq11h8RSygjceFyIOOV8d6y+qGMfUBNuH3rAGoRY/d1/7DJWI
 PNe7EAszaEyQejtQvZ4D8Nh5Ptih18K7bX3xLwvulp4xqBv8xNF+yekdQhn55z1p
 kzU0na8hPrmhADNLPQSY3l5bFAshqnmeHy40D1f7lo2cqIluO2NzeXlftSMHNaTt
 vMVYkg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e11r2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:12:55 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5d6036854so242514c88.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462774; x=1798067574; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MUfXbBrIcNBNU01g4n2Ce6yCOVLMCy9yfHG6+xEDQNA=;
 b=GI7HUx6KhZYpS88sPb4XFdptRO8/eWc+x/dxboTGTYDfUzZI/LU1xgGkNMKM4UEOIj
 Acj622/EilITUCjA32awz9DElD9ywrKTLsjS5e/3ntIXNFmv/S77151QCHC4VdprfKDU
 k0wcZ7cCHd13yRC8bKFKvA7ZEpyoiLk4GCF8Gcqg2FESSpYZTfPlRJswT2SMKgKmAxSB
 jt8/VUB14OaJEOp8k+4VMbNaYvmloB+eNOxTiHi/2sjdz8jIaHx488mlzHg2IsSrJFAT
 eGr2sIJV+pkyn7vl4DY2XdX5/JyjzJT3+KrBgxzlNvCProHZZnNvGRxWgKeguronAIuC
 /M9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462774; x=1798067574;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MUfXbBrIcNBNU01g4n2Ce6yCOVLMCy9yfHG6+xEDQNA=;
 b=DmTZ33nf//t7D2cwNwp6aCjcXFR7HSqTTQDKcpsTLpAWXFTbo3jvCyXQeyGtkTDiut
 z+5M/ijAVtc+Z2pLk/8l1fV2cTk1ru5p/tU1PsFu//5jCWreisD80MLtu5SF+L41oQhv
 pHxJymVbdBG1BVo5Gdke46Ph9DB9KNe8M8IUc2r6NrQ8ghGpyv1Rc33SaKKFJ2gFgG9K
 MuUWl5CYTLGJUqkqLecYT3QaPBwlV8JfyrLBvyMhREv88E3RaSJX/LgssxmvMLJESATa
 XrKIjoDteGbuS5/c9VbaqZWmmFBfpYpOm31sTRWLrBn8aEWUfEsm9H8y3kLo1NoEo4+D
 6LGw==
X-Gm-Message-State: AB4q+uGuv1/cd9b4dM0VYOp+DdKoVRuvzj9deoMe3/4FV3IA/JNfOuKv
 sPPJF05j8llAspVdEAiPLpDhiCfYZlD76Csx8yddmCYAtC52hbW3FIBZn4MDM/UvyeIjq73tSv3
 lHJfHCoyWX2LAlMPDf/EUH/B4SRlsO94tKvPAEIXjdif0Wem215dFZCgz3+svkxDYOA==
X-Gm-Gg: AZFdTZfYhPcWQt1ixVl1U4HzakkgHBV29885p6CCaAqCLVcdA3H1W19qiMmZI5M21l/
 e9zjRooyHa8j61MUyuWknlfGH6xQlzC47FBTn58AvfgVB0dNMJypgVXTzhhSlIKYjpUmBVOSfot
 NljLhUdFuNU11EmROu9fltX4BKpdCgpdmxVckic9DCbDMecb+xeJk2TFtvXEkWqnXapKMSk7+RE
 1ApAbjpzchHPuBWOKNuFCO0vJKGGxqNlLKsqGIvbNK/2AwlVAEJjkSDIl6zBtGni6SWSr8jSIc5
 tz/xqJ08sW2bOx1uJ+viNqfiuUc/DHjddShvTX9yLTzDW91AucU24s56PEQFfF5YjIwTB6opMrE
 b3b2ikDIP+Xfq1Tc9it+ASjfp1degFUS9bD46kuYhLGrBdDb3TNEHGh6HBWZKpP7HZ2Pt6eN+LL
 CTV4iQAfHB6HNv7jhI2lPZKkv+Yz3k2z5OBY3qXmn+1TwX
X-Received: by 2002:a05:701a:cc53:20b0:1bb:4f7f:1c7b with SMTP id
 a92af1059eb24-1bb4f7f2241mr934202c88.29.1797462774237; 
 Wed, 16 Dec 2026 15:12:54 -0800 (PST)
X-Received: by 2002:a05:701a:cc53:20b0:1bb:4f7f:1c7b with SMTP id
 a92af1059eb24-1bb4f7f2241mr934172c88.29.1797462773700; 
 Wed, 16 Dec 2026 15:12:53 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.12.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:12:53 -0800 (PST)
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Peter Maydell <peter.maydell@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 01/15] hw/dma/k230_gsdma: use own AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:12:18 -0700
Message-ID: <20261216231232.85017-2-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b231af7 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=W1EdII_2t_ZLNVlA7d8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: vNpYhUxLDwgvcA2EvCGPApYjdSyYZ9Sg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX0oJiDC3c+FkG
 59HGGy0qhNMsSZykeJBQN80OytajD9iiiQdGwXIzX7ZkHrqb3CDBpKsywRmLaji527YCyjNZyVr
 fT9+ri/8fmMHVbeQx1EvAdpxh5xlJAc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7vtGqRPZlYWv
 2/jbXdI7bOpcVNJV4s1YMLyuBVmKwvCX0gAwb+n2lF6q74iVoKgs2mVc0Km7DSkPGz6/SSYKx/o
 WT6QE3YJDk6VG9MVxE9ZexMs2Ix68lMwOk7MsDxHK/hEVosE7/Ta4qJ/5p3hffGKx6CPvWwY27V
 BFTH4YjGJtzs+PpNoDlCCj5ulfvMzHlh9KPxBd9ukZDmJV8tEkVR4Je7MRzWQhewVWT7QnA5+Bo
 wX842Md10uHtQaETzJa9HGkNRxYg4RZxvi8x5lNT+Umi8GkVXF4gUVc2OzsKaVpklnOw9+tpNmN
 0LvBdwooNpxcE4P0rxFHYquofK2guO6mOMNfvnkPcBI+F8Z0IlpGGt1hj1O4MDfWe/vhgLYyBLJ
 Zte0U94Cw6EHNueO1cUyU/Kd74xvNpKcaDTaNxCGsdDdWJyzDeI/NP0XEbKbheALioHDhjQhedW
 WP+nUFEUDbZv6nlSsBg==
X-Proofpoint-ORIG-GUID: vNpYhUxLDwgvcA2EvCGPApYjdSyYZ9Sg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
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


