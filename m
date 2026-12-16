Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1B5606A33D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aLIaBzWp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uxam4v2V
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyBM-0006Uv-2F; Wed, 16 Dec 2026 18:13:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBI-0006SH-6G
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyBG-0002tt-0c
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:13:07 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6gf81242492
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 11O85y68KaaeR4rSLt2wa2F1rbvdyfsV0DaKYL0TxIY=; b=aLIaBzWpW1hhGJEF
 QoaArNKwf6lZjkPAsLAfpQSZALemyQ2w0sXqRKGjWD7Sl7ZyV3xQ/1UHPU1iEM7w
 nEDPcQKUKYfPwZD65KCPj9swBpatlD1WycU3JzatTFt5+DUZ3E8HSbIRSBhPGPEl
 ufZLTooY4kCPjgRX5lsmwXNNZnIKm1Fd96KTth4KJluxfZAjdorRoXyfgUjRkw1v
 LaMZ3ZqTHHbXFb8J2mZzvoibm4akuRBMtuKj2EOHLFX8bx6pRNd4T0VYfp1xH42L
 J32vXSzkyA5bAkmfwMICjq++eHBzGEL0+64KlFzlb0qe8c1Bt6WiL2T3jIpSuyUD
 HFk+kQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstxne-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:13:04 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386c3309469so136883eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797462784; x=1798067584; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=11O85y68KaaeR4rSLt2wa2F1rbvdyfsV0DaKYL0TxIY=;
 b=Uxam4v2VDqU9BAxAfNfOMBdpGpJ0Xph2mvPZyQCrdadj7+MYSGbb4DggwG1ChH8icG
 Eyo2xPWE0JWe6vhvAtuecMYf3mo9JDo6VRZy9orGm6NaUI3AMBsPMj/fQzec81TdWhxT
 PXTfV+X5UkWITLwUpycJ2HpAGnTwA3NeM7qWq17ymcgO+DQ9DPML0aatLpjv3qP30ljZ
 9YsShPSqZRuzPiNMovUW520+Jw3uTXZQAScB+BQCQFIzeTsaRC5cvWjlUk9Sw//wRzQL
 0HDZbPCKJHNvBol2YPFGFb2tKLlZ4UZr7TMNBhaP03pvTs851nX53b1oa3baeiSbyaiX
 kB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797462784; x=1798067584;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=11O85y68KaaeR4rSLt2wa2F1rbvdyfsV0DaKYL0TxIY=;
 b=bnmeBD06c7aLQ+hvRA/I/ROzUN73q2y0QZ+X6dPF0XJCFyWAhZXh05EmizJK/Wo79u
 2KsPYSptFEHK5whqFuAxzltIkR7f0MvaOTFRsJ89aeh7gYwVlZXNfaRsl0P8ouRcF4LL
 eLgY1VLvetGtbs7ZtmjdJyI2EIvbHrOzoEvwJmCTNNXEFX3+wL8OusQ8dN8dz78XnUSN
 j/45KyD50RKByKNp7s6Ch22w/n+BDXA/T2TRNxMDuFhqRMczPV8NT3BdQtgxTsv0FOl2
 s6dDNMuJZ8AiISkTsJ/n26q7sBRaY+6EtWLR51f4zrOOGn+hNb622L0Us3JKYRU5xclY
 JUzg==
X-Gm-Message-State: AB4q+uFHDvFeoSM2Kn8rEU286cANU70bA+cTXGbdqByoP2QDXBZSUc96
 yD40AsaEdQTjIzJ9yLxtgqBryPBT6V34dMVfbRS1wK01PJqPpFV9b3NxBaDDZqq3PjF80mL9dWk
 rCvIRMS1ZkVTWLXYq3DmCpl9Zhf/20z7Yt+7vDvUFVmV5+e5RMQEvVsnBC8cNFEMt0A==
X-Gm-Gg: AZFdTZepfVr3X3np2qCm0G7NYum3tA1VsB6ELJ+EFmx8zQUoUhjx7/AXhaoy6dlZ0Lj
 Vr63jPpLqaDjphf3O6oJtaWk0cze/g7rLPjCYpeFW6ZyYM9Re4SFDpHX+zyXp09DZ8v/zyJMGkX
 8dj1Vy34HniZs8gEYAe4K3Ngg54iz5jcMiplWI8GQNFKIPM8K0YYIO9RPdwjt2+lwg8FN3KNi6q
 RqstkAivYAxUEjF6cKKqaabCBlQPclTd8r99plqkgVbVHUwvEPNKQ2tXRt1ynbuZ67T9eh5qNcb
 ku5QPOnBkyt9DFYY6o6xIVvO47LUHCXIOWBKpvKL3dO0Uwx1AQubsEKv+boXyYavrat6lYjVPLU
 r7XDjad3QflDi6b0coXpvoNmfKKA9KkXKcYphSTkiznYYPwc0kY3nnqH6YT1g6rtA6zPFT29xr/
 pLtPFj8wjMcNQ5M/a3d+Toxs/VwTlG8x672j23nh0YbcIw
X-Received: by 2002:a05:701a:cc9b:20b0:1b5:8f22:9803 with SMTP id
 a92af1059eb24-1b85291a1bfmr4075399c88.1.1797462783793; 
 Wed, 16 Dec 2026 15:13:03 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:20b0:1b5:8f22:9803 with SMTP id
 a92af1059eb24-1b85291a1bfmr4075381c88.1.1797462783239; 
 Wed, 16 Dec 2026 15:13:03 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78409a9f3sm13662605c88.2.2026.12.16.15.13.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:13:02 -0800 (PST)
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
Subject: [PATCH v2 06/15] hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
Date: Wed, 16 Dec 2026 16:12:23 -0700
Message-ID: <20261216231232.85017-7-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261216231232.85017-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231b00 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=aJ9nefOiXqsQdeZcveYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: O0xJNG6P2e4QEWoBimVZI1bFWr08-Pku
X-Proofpoint-ORIG-GUID: O0xJNG6P2e4QEWoBimVZI1bFWr08-Pku
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX69rg6RE3OJsK
 +kA2ifkG9qLew6w0p1bENWHuIDqVWgs3J2iO689/RbM1lIlh4TXkhIsDzPTN1NkYDk+6FvfKJ1d
 tG+49smg2nHlF8d9M8uE++VfGDfEGocsp7fl4yo3vebKEphue38A6MD2ANZs/OgLbz8y7Rs/91u
 fQn0R2wcilOIy9SCF+jIa59vCi+askh5ZWWUG+y/Q1ObLCg9x4sTgZ+WWyyOysjjySF9EUTE7mb
 5Jem/8cnbgxe9Kdw/8QGY6TDs5QGyjiKWuTn1zumpSPcKAt0do0nooEIKAqxZMSKgOG+Fd6jKnW
 YDMQQ33VAmFu23YlDIKEUt0p8YGNl9VNmKUmWfZCJORbkgw8bHWoZb18/REhJ1iotexFAxJz9sJ
 bwYrXPjSFbmgZKCY9GVkTvo3gcKrMgCsbsyu8trsqGWdoBEyYDJbmOPrYxgaegUxOfBwFcHxshq
 ZRD0RV66Q6AdRQydUyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXwEZB8DZLHl8W
 hwYyIYMPLxdpuNYvhQkMpk72lfLNSiTcqNccSZxB96wN3fHvIvkgFYStwzhmIMLOGLyOQGCmnnO
 2ze53CJOey2FlEH8JHy6yy/6UCdcnZI=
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
 hw/dma/xlnx-zynq-devcfg.c         | 20 ++++++++++++++++++--
 include/hw/dma/xlnx-zynq-devcfg.h |  1 +
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/hw/dma/xlnx-zynq-devcfg.c b/hw/dma/xlnx-zynq-devcfg.c
index 5608460dc7a..f49ccdedd9c 100644
--- a/hw/dma/xlnx-zynq-devcfg.c
+++ b/hw/dma/xlnx-zynq-devcfg.c
@@ -163,13 +163,13 @@ static void xlnx_zynq_devcfg_dma_go(XlnxZynqDevcfg *s)
             btt = MIN(btt, dmah->dest_len);
         }
         DB_PRINT("reading %x bytes from %x\n", btt, dmah->src_addr);
-        dma_memory_read(&address_space_memory, dmah->src_addr, buf, btt,
+        dma_memory_read(&s->dma_as, dmah->src_addr, buf, btt,
                         MEMTXATTRS_UNSPECIFIED);
         dmah->src_len -= btt;
         dmah->src_addr += btt;
         if (loopback && (dmah->src_len || dmah->dest_len)) {
             DB_PRINT("writing %x bytes from %x\n", btt, dmah->dest_addr);
-            dma_memory_write(&address_space_memory, dmah->dest_addr, buf, btt,
+            dma_memory_write(&s->dma_as, dmah->dest_addr, buf, btt,
                              MEMTXATTRS_UNSPECIFIED);
             dmah->dest_len -= btt;
             dmah->dest_addr += btt;
@@ -401,10 +401,26 @@ static void xlnx_zynq_devcfg_init(Object *obj)
     sysbus_init_mmio(sbd, &s->iomem);
 }
 
+static void xlnx_zynq_devcfg_realize(DeviceState *dev, Error **errp)
+{
+    XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(dev);
+
+    address_space_init(&s->dma_as, get_system_memory(), "xlnx-zynq-devcfg");
+}
+
+static void xlnx_zynq_devcfg_unrealize(DeviceState *dev)
+{
+    XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(dev);
+
+    address_space_destroy(&s->dma_as);
+}
+
 static void xlnx_zynq_devcfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
+    dc->realize = xlnx_zynq_devcfg_realize;
+    dc->unrealize = xlnx_zynq_devcfg_unrealize;
     device_class_set_legacy_reset(dc, xlnx_zynq_devcfg_reset);
     dc->vmsd = &vmstate_xlnx_zynq_devcfg;
 }
diff --git a/include/hw/dma/xlnx-zynq-devcfg.h b/include/hw/dma/xlnx-zynq-devcfg.h
index 3e3cc7b98ba..52af06fe90f 100644
--- a/include/hw/dma/xlnx-zynq-devcfg.h
+++ b/include/hw/dma/xlnx-zynq-devcfg.h
@@ -50,6 +50,7 @@ struct XlnxZynqDevcfg {
     SysBusDevice parent_obj;
 
     MemoryRegion iomem;
+    AddressSpace dma_as;
     qemu_irq irq;
 
     XlnxZynqDevcfgDMACmd dma_cmd_fifo[XLNX_ZYNQ_DEVCFG_DMA_CMD_FIFO_LEN];
-- 
2.47.3


