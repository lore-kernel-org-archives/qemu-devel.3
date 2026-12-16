Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F339E606A320
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYxBfGXi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=knaeDRRy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBK-0006Tz-Og; Wed, 16 Dec 2026 18:13:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBG-0006Rp-Oz
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:06 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBE-0002k4-Ng
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:06 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6ZEE1242315
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8/WyWgVL0owY8mEAPzLX+zcmhX/CBAmUqEKGNQBwQSo=; b=OYxBfGXi/3s2E2VX
 709Sb6pZHRuC6Q8wcifbj/55ECfYgTSdCwzo64D4xNg42zeo03M0Fdz8b4k0Pz1Q
 ecj4XO21JbSaWeLANDRrfpGGRYtWHA0CMyObzUNzWr5Sp8oYDPM5sSf0ZBF4R4+g
 pVny0m/yfTUTnAlcqq0SAZnhh6tdQL2EtqgVF4kJTwFyOcN9XbqejXEorWTLDzRY
 26/X+OedDzKtbc38/TFP07sPDR1C7F5LQggaLK5wRnOMI5DkxQlig4u87PiV/AlP
 1MqT2Vqm6ai/3qLEulyfzisznaqCMVW/w/AIqAt2/mBVgZhn8Tn3d+sI0n6c+8bP
 YvAWsQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstxn9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:02 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33713e5e6daso122484eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462782; x=1798067582; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8/WyWgVL0owY8mEAPzLX+zcmhX/CBAmUqEKGNQBwQSo=;
 b=knaeDRRyS/nmHeGVASmaYdoObIHxnsZ8JZLaAsimXt4ZaBkDHlwTOkae99MBKihxVh
 8miIG/gwupGMtRfnJ0aqSMh18Ah1CMsJg9b45f5EWuOHuBo8bZTycO2PXc/xQNXBp/kq
 JfAKIygffj++P6qs0SziBJAhDOzO3eE6cvgl+VXyo+eCH3LNGbG7zQdnn3j8vyBDSqD+
 f5HJzznh10J84LF5X8V677DDT2RjNozV0aK5vPs+CwXs/ZiBVAd4vyEYp8E1deaiZhby
 mFzRoJHrYw0/iEhhbYTn6EuBhL/v2VfI2T/VRhOg6z9G6sidPilj+0ccxiQ7QRy5PRRS
 GLkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462782; x=1798067582;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8/WyWgVL0owY8mEAPzLX+zcmhX/CBAmUqEKGNQBwQSo=;
 b=jVntVi68OTEtoY/JNJ5Vi4Zmy2jZlvuHKgaVGJPhYAh3e7cY6O4D03NkjQfulcBbpe
 fEBktLJD6mOvq27eZxWacvWlXGxnIro8Ext+IhM21/27OZLA0qPT3OdfhENCmU6KFvdX
 Z+dxRvU2r1eOjprRDB4Jqh1OydS3vN5HQzpLPMTn6e3P2xVzpUGSQ3M7uIXRXMJKh9Mt
 nWnUxWznGeQbPAjBKLM/0NwI0JH/fhlUR2hnaRwF/eKMI30nfQwsk3nfUkgKaWJiF11F
 2bqKX9EhVYHgChqyAISpLylKx9xeQZUPOqZ9fFEs/QvS1KsOcKo8Na9HLn6r5FhYEj7H
 ak3Q==
X-Gm-Message-State: AB4q+uH11+3g2lmQ72Fsm0ArxGyLtSG++BcBG8cMA7uWcSs5ly/MgtwY
 NiLdifVOOOH4MTFU+4ivoe3yF5riCTw9yeLWU0Cy1VDPSf7aimklrehd3YhsX+rqNFjW/J4gCWl
 uVHF2ZfK7Zdmbsyt3IC1DxvUBBLBz3Ueje34efm3S1LATPl47mxcvNjqeexxxOLCWew==
X-Gm-Gg: AZFdTZei+Grxxdqa4RhGDFB4xpMQzelbr6vDeeue+GHI6qUpoPc9ttpOgn9fIj6Nx8V
 QL/LOQF4oWqDCIjDLz/rl1f7pd2KF4IlrHkAm8lCrgxc6O6nI2lywxMNHiK+h9NDe7FUIx4oPJi
 SkS4bJQrF1LYw3ow+2dPijieArwMywqX4J6A0y1zeQM+2uWvtpU6IdPLTgQrrbogJv5yWhaAIMd
 zyTBs1t56aU5uwMpo7mla6nhplNSzarYLy/a0aTwUBoSWxvvoYQutHplxSQ3Ud7+3kmVvs6Asql
 hjFFy8qSPn2jTU0C8hK9eJjaOYr5wiwCIDWWbeNLaV6scv9pnXhmarTQ98mW1NMzYCH1a+sSz4c
 Xn6uH3OPO31wlxDkyW+mhv4pFndqIwOKH0nhdMimq0z8Wa3vg3Cmj03Ep3RULkxY690YebTxQf0
 BbIzd57s0BQcohkjU0Gz61DRD574KmZ7wWi+HfrJMll7Ff
X-Received: by 2002:a05:701a:6985:20b0:1b5:c7ab:b57 with SMTP id
 a92af1059eb24-1b85a09f040mr4189256c88.17.1797462781521; 
 Wed, 16 Dec 2026 15:13:01 -0800 (PST)
X-Received: by 2002:a05:701a:6985:20b0:1b5:c7ab:b57 with SMTP id
 a92af1059eb24-1b85a09f040mr4189226c88.17.1797462780895; 
 Wed, 16 Dec 2026 15:13:00 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.12.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:00 -0800 (PST)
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
Subject: [PATCH v2 04/15] hw/dma/xlnx_dpdma: use own AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:12:21 -0700
Message-ID: <20261216231232.85017-5-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231afe cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=H_gLjvAXhyGH8hfbaGcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: k1gJv_TvzeNEzB9_tcXIUINP8sGwn_Xx
X-Proofpoint-ORIG-GUID: k1gJv_TvzeNEzB9_tcXIUINP8sGwn_Xx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+4+iKt0/b3QV
 HhGI5r8f3TjZQAPBSIzKiX/cDHz8Q76/Zinv9taChYCWpHyeV8HM+WQVsC7wPKArYeVKJXDMJSF
 Kz/jFKORSMu59dIbC4g3KG6gc0CyU9nNFiWufRgolRKAYC9MDdCRI8cdF958dCCJuLE3OWBeYWv
 LogelDvsocLMszWtJ0om5vmW1GP+y3Eb8tvwyWH0CAjerwojDPTsVQ4tmonDaOkboX+/BtflZf4
 I1clZAyigSxwlrSlKijGYE/ArFS7TKPnVXemp123ydzkkDoXmqCGni+H0OnF+lE2aE1wysNmpKZ
 gCORrhgDoamt9ZqjcpL7PecXl3wMa+ktKVdFj3Bkfqvwvg/9EXcUGkHpFCGiGiYOFw3CWRWBnQa
 1yiXK0XPKtu+Wu9mHinO5nODI5tfVtcA9ESFXBe6fScPX3pd5PM5FAIqhkxLF/dhRNhN26MRsUg
 UxBSdFbp2FihHfmTeZQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/c27Kth8pq8O
 35G4BYcA6tKRoiOla6g1sUMoIa/ucPjbcIVEOHiISE+NjTGKTHoC+XaAa38LtxmQeLgHwjVAo8I
 PLEeuexwlkPolu6g8rD1EeuwSGeKO3A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/xlnx_dpdma.c         | 29 +++++++++++++++++++++++------
 include/hw/dma/xlnx_dpdma.h |  1 +
 2 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
index 9d8e7593698..943f905f47e 100644
--- a/hw/dma/xlnx_dpdma.c
+++ b/hw/dma/xlnx_dpdma.c
@@ -576,6 +576,20 @@ static void xlnx_dpdma_init(Object *obj)
     sysbus_init_irq(sbd, &s->irq);
 }
 
+static void xlnx_dpdma_realize(DeviceState *dev, Error **errp)
+{
+    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+
+    address_space_init(&s->dma_axi_as, get_system_memory(), "xlnx-dpdma-axi");
+}
+
+static void xlnx_dpdma_unrealize(DeviceState *dev)
+{
+    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+
+    address_space_destroy(&s->dma_axi_as);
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
+    MemTxResult res = dma_memory_read(&s->dma_axi_as, desc_addr,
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
+    return dma_memory_write(&s->dma_axi_as, desc_addr, &tmp_desc,
                             sizeof(DPDMADescriptor), MEMTXATTRS_UNSPECIFIED);
 }
 
@@ -772,7 +789,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
             if (xlnx_dpdma_desc_is_contiguous(&desc)) {
                 source_addr[0] = xlnx_dpdma_desc_get_source_address(&desc, 0);
                 while (transfer_len != 0) {
-                    if (dma_memory_read(&address_space_memory,
+                    if (dma_memory_read(&s->dma_axi_as,
                                         source_addr[0],
                                         &s->data[channel][ptr],
                                         line_size,
@@ -801,7 +818,7 @@ size_t xlnx_dpdma_start_operation(XlnxDPDMAState *s, uint8_t channel,
                     size_t fragment_len = DPDMA_FRAG_MAX_SZ
                                     - (source_addr[frag] % DPDMA_FRAG_MAX_SZ);
 
-                    if (dma_memory_read(&address_space_memory,
+                    if (dma_memory_read(&s->dma_axi_as,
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
index 0fc24e23ad3..0d506db7be2 100644
--- a/include/hw/dma/xlnx_dpdma.h
+++ b/include/hw/dma/xlnx_dpdma.h
@@ -36,6 +36,7 @@ struct XlnxDPDMAState {
     SysBusDevice parent_obj;
     /*< public >*/
     MemoryRegion iomem;
+    AddressSpace dma_axi_as;
     uint32_t registers[XLNX_DPDMA_REG_ARRAY_SIZE];
     uint8_t *data[6];
     uint64_t datalen[6];
-- 
2.47.3


