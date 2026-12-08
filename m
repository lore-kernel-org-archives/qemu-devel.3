Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71094606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLUIuwad;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JZvJRu4X
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48e-0002e3-PU; Tue, 08 Dec 2026 17:58:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48Z-0002dR-L8
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48X-0000pw-Up
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:19 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kjmw0025203
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=8iLTdzA6Nga
 dOer5ILgA2z/fsvhBUyui52pGi/LmmCw=; b=dLUIuwadFLNzUvMW0hNR/tNw2x1
 W31vlIjZPlpPQKK7y9Q+abldYrE07atBoSW2e9Mw4Dcj6wqBDYVm1lnbJQBa1ED1
 CHhJtYjSfKrRdm/Oojk0VLLXpsHg7zEGLyuYm5uoNMmgCA42o+2UnWGW+zbCLfdy
 P0QWROKYyWSdzg+1ioNwYSLi5Zbt8XYo90Bdl1cq7hqDstSvIsWHQGSp7hjekdku
 Q+NboPyVahcZ6KIkToGdEp3NcoEdVEbd0b1AcAwc0YVPvCvWcGfT5X9O411BIfb9
 47ZzOH3uXhTk/ZNZUQ06ZRsIjxV5ZQckXXnVoGrqH3JMh9xk6NwHCj8FyFQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer8kct-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:16 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-383ec96a7deso574501eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770696; x=1797375496; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8iLTdzA6NgadOer5ILgA2z/fsvhBUyui52pGi/LmmCw=;
 b=JZvJRu4XsyBR/doD1Crb+CQnYSgl6FdRlebPtLsjwx0nI2+UNMzAtnOUgTtLXuayzO
 FXB4dvwD9Jmn6pz8mNPh78567cJG39UscHeGJBZlZGkypUsZ8SH46ruTh3d5GyxmK0oP
 py8PMnhqc5JmNMbxXCx2QbuCT4ZrkupQxKBoKNFxOmGAn7DHsaBMiQPBn0RvsKZl/1kr
 lONscCdZLOIRgQypvQEFe20VDctr+2ZIcprCcXb4jO7oKLFIb01luPzRSEx1w1AOIwsu
 GMOVKukcve78gr7+E0WUximcI6gsYfPn1DmjE2uL4tZ33ABTEVeqFc5wGmR0J7ht8WRt
 0CWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770696; x=1797375496;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8iLTdzA6NgadOer5ILgA2z/fsvhBUyui52pGi/LmmCw=;
 b=Y3YiDn8fJT60CoXa8e5MtSr6Jda04nVZcvJtiDnKuHRHGIqEPYHrDRkfWJPm06rRVD
 4/eZV6cI0V4E9Cm61g+jIbehrMtFwWXyjOAlLsOjYNWloroaogMYS2M1xmvanIEPvaG+
 YaxkNgu97IAMSE08+wiyF4QGoQ+ckNF4UwI7QWbG0j5lYRQx93DnxfHcyCdhLHgGC+DJ
 I1Ntx8+sz/dLIpPwP60NzACdH8P50TiXG19npLOxs6TDkjN3YumPk8vo31cbiTUgXuhL
 1x3HhsbMEpRs7KOpIZ1wbv4rAAyXz0YxzwoykVbTqnX/yKObXSCC5WRxnQNTzuw229uB
 8deg==
X-Gm-Message-State: AB4q+uF6yaMRGGiWtOEKFWHmIJhsjKfKD8OFfCJH2QsRn3C//nuEe62D
 pdKDxBGMiDV3Y5kHNwqBhuy5eNi7bnkOdPmG037tIpaSy/2Tk2pSpnJ251FSYiKi4mvcIpa4pPR
 tJ3j93Jtog86M+xog8/tOWbsiZ+TI0XYRNhHcfNxT/eh0n1hk0jut8hm85suPDN92Ng==
X-Gm-Gg: AZFdTZcB8W6wSkK0GgYDt7xEv8qWvtHdBwAw47rAB7PG6fThM7Byph8/i4RQpT5JaIA
 qUZONdZj62OeWSEty2BwWILBE0FjdtAKBbHhlFcryhb0xD3oNcLdcc48Ks2OenZT/IXjsI1+wRY
 3shviV7Wqw0uYVU+998ZHN0LR4zDu3HGrbL3PqaB4K8F9gbGgKS+hrhwvrGWL4whxKcl0SK3jsi
 x/K0bKsA/zTwLY88d6R9OdgdA+N86kYee2jvActu/F6q6hGzQp1ygT+MAuHiUoWdg2ygFgQWHa9
 VS52xOJzbqqPvINFctlfvHa+u4ZPqOd9g2lIBTSMIqbSvpA588kgbvjW4ncIye13U/McpKlFPJt
 vhB77crHv/+xUpmrCna3Y7wjpwf1fCAdl63bH2c83KWK6u4kw4YKr6dMJOnWkZvEmaU+SD6PUhl
 wtrLXS0CjwKBr0+bZvONd+q5vAfULIsNx2DA==
X-Received: by 2002:a05:693c:2184:b0:387:46bb:75f6 with SMTP id
 5a478bee46e88-389bc377256mr759816eec.25.1796770695781; 
 Tue, 08 Dec 2026 14:58:15 -0800 (PST)
X-Received: by 2002:a05:693c:2184:b0:387:46bb:75f6 with SMTP id
 5a478bee46e88-389bc377256mr759796eec.25.1796770695328; 
 Tue, 08 Dec 2026 14:58:15 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:14 -0800 (PST)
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
Subject: [PATCH 06/15] hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
Date: Tue,  8 Dec 2026 15:57:52 -0700
Message-ID: <20261208225801.1458801-7-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXy2IHN2CDH3C1
 K7uFSC4ilqdMF1oB9ZUrCapBRhau/Adiksm0UT0xwDTmdRBuVujnFBWJZlym57Kzfyt7Dve4/VO
 8s77034tWIKayOc6+y31rl5FS9VjrVpYD/aoqd/6QYQnXCJ+Gl6u+BT6B8HiT70bjb+O3+uUcGp
 3vIWimQhqSPRZjhUbEogf4u0ZwlYpLQ/aTemFSBQCkjQmOoBSQf8bgVekHciXiPaI5m8/Ar92uQ
 TtWAwa9k1MTqVqRjIYhBGsEY+b0t1ghEIeHHXerkykPuAJtwQfvNRTEMkXcrsWT0oOkN/VxM6XE
 iQFgNv9Tmba/k6rys1EEYsaGz32xmSt4SK0BJU8D0UXGc7mBTuhgUd0jX8ApfAsXuIYwWdD1uf2
 EIcIxLr+6di1uu1Fzu+uQdmQiJMjr7WXDXJcR0l0aK8skagPvdExWNxjpWevIEszUtEZuKKzRlx
 Yg+XkiILsPx89T/RayA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX73Q4C4Y0q4tw
 WkRPF/GNcPYDwoqKc+haxGUlRXg6NaU0YJk40FQClDyUEqUvX3xVYRFmyxZQi0Kqf8+846woFZV
 ozVde5oDMp2Njzwo12VRxhNuA7gsAv0=
X-Proofpoint-ORIG-GUID: d-4TAOXrIgM6hRZJmrA1j5r7X5nHIoB8
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b188b88 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=aJ9nefOiXqsQdeZcveYA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: d-4TAOXrIgM6hRZJmrA1j5r7X5nHIoB8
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


