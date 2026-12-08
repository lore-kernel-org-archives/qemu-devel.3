Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F84606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 22:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mRCMuZnN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jnbWVrlt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb48l-0002hN-KF; Tue, 08 Dec 2026 17:58:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48g-0002eh-Lo
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:27 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xb48e-0000rF-TH
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 17:58:26 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8KkD6x3255927
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 22:58:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=YIiRpGGVIOL
 sKemfI2acR/7YgANRs0qKEOdTtZS+vBw=; b=mRCMuZnNrPB56F2hacVIY9QWtoe
 P+YMbVEorMgzWfWFBa/XJonRQXGn202GsPoTjJgxtz1P0xqWoptlo3gmUkZEVna8
 SpudFCrCy+MxmD53IPtZbDDn/WKnp7PIWETRO+pqyRWYtqz94Py14K8kg+hR5zXu
 93mSqgfH3WcNnM6JpCWCXFut80JbHzo2KVxiJVrhen2ypkzyojw7cHj5tABKALb2
 qE6XvUkLInwULzxBMZYayeo054ursM61W3z/GB5N7gJJupI6vkp8qnqg/WQ9Qaat
 5HIqp8cplM1Htw+fh5PeLqTWFnlcUndU/xlmvo2yOO2EQJ/WyhUy6niGvTg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfpbey9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 22:58:23 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-387568f8f14so386020eec.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 14:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796770703; x=1797375503; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YIiRpGGVIOLsKemfI2acR/7YgANRs0qKEOdTtZS+vBw=;
 b=jnbWVrlt9u/VHH+phP6tIu8wFWWiuG5QPOfY+g0yaNkkUAIEz/erDgLl4nNZFjBGKV
 i6o1Sn5Hw2Q11jOAHcsM6uxK7iGDVb8yVHuFe0tBbMNmVqCRcLq4ymJKtMGO0r1hvBIC
 o2WVy2VN9oCoXXv/HCXjjDSNJR+iFlmRzT0ppCGAV4ysJvQ+N6+M+xomeoo9lyJzA7my
 U/gdib5YmIp8OBWSFJYezFPgWCjv/EQWwHdNC+15rcuvU/jGPIIT2yRLmOYnMOgVBrjl
 WAS3wsqRXGmOXLhjIJBPsr1FdfhKbAJpzR6iOMjdE4HpcMKreaKIzOS6+kQq4+TqPxof
 Slrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796770703; x=1797375503;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YIiRpGGVIOLsKemfI2acR/7YgANRs0qKEOdTtZS+vBw=;
 b=IYEWWUyrag0Bg4RmE9NS8DAh8L5Jp0+Km+4S6FH6ZugsUxOED3WmFREHdBfjHqyQIy
 sxF6Hf5j5wH8Xrp5GlV4zZEI7RQ/VI4pHR2kEYnt07vO0Y1jPU1hoZ+JqQVzPBB4osWu
 LeZJo9eCIZ0GSqb+wFsqI/cjZsjazSLH06wFTBrwtf9EVI8i7sChiSKPy7ZlYnZPR2VM
 1w1ZH/0ELllLDx5mLrk5/OEJPkDC1fzcik42tkRQBjWhSIefDtbNCI5zUzfC2q+9RlMD
 zY484YY041nHj/VMz7hzMqLnjFZcHeZb+nFjnpgu8/EemyQeyPGY5h+AoOs7a/RGuR5i
 x9JA==
X-Gm-Message-State: AB4q+uFy6XbfW6Xz3u2Gluyvlg0Rhqm2QSQnjSW4V5EZ9Oyo94/ZTpkw
 WAtGW3Z+BUfeN3gCEaN1Zibdf3/sWzYVpd/FvcV4mUok3tIw2wVWJwZaoW+8sgdgmn8TQMHtu8l
 JalNkTrxDUoCuVg5MLGOhdNvcHg6/f0nZTF/8M9CgleLihYdRGIUohEt2A9KpTtM+aw==
X-Gm-Gg: AZFdTZd9AqR5CPW2mYFboMqSA8kjm62UucDlfenDEydIpnXlLquQinLIFSv4yS0Ihz5
 ibOAnpCqC4lCYmNEd3QbPhRVo2D+fzliJNhYQf60Kx8M6nSfuX3TMoOaJo4wKCYjscg9rupTGu2
 AzXJ6icJ018rzHGaXaqqgnHfYxhK66rbmmQPPTShM4Fx8oDfQDvkTseW5FdwEGf3Shoto1HC38q
 9BKfxQMCF0RQjCe/gk8hbJ6g1kIzzywBg0CPJJ1fgcWpja5+o1U036Eoc2Mr8feziV5w4GAZqo6
 YvO8NbViMQ1JU1eB1Z9cSXXN0VI3A8qXmMXsnj11pT9WeYmS/yZBRg3UNATcijDDa43VTobplpS
 iaqXM1GSVPTbTFlLo+WfQpmTTY1vStjNRRE7RZfx5CbGeefBqjPnq+o+zrmz12pCbvT0V9fTX3/
 ZIFvhjHSS42J8U4wpVvXQsKv9Cdl1cNOnvHg==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id
 5a478bee46e88-389bc3af106mr1196815eec.27.1796770702634; 
 Tue, 08 Dec 2026 14:58:22 -0800 (PST)
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id
 5a478bee46e88-389bc3af106mr1196781eec.27.1796770702090; 
 Tue, 08 Dec 2026 14:58:22 -0800 (PST)
Received: from debian.qualcomm.com (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm1148312eec.4.2026.12.08.14.58.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 14:58:21 -0800 (PST)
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
Subject: [PATCH 12/15] hw/dma/rc4030: use own AddressSpace as DMA translation
 target
Date: Tue,  8 Dec 2026 15:57:58 -0700
Message-ID: <20261208225801.1458801-13-pierrick.bouvier@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfX66ZlLh8u8GZS
 WfS3zAKcxD5hptrFWrrj8ZeNk7RRMlCZsUcYnMC2yiRs6xeNcQjqOah1pcR/zUsrgUVc0Jq6yUR
 mqzppRLBE8a11RxxTovPxq+SmdZwc64=
X-Proofpoint-GUID: 9TQNfjbPZM7JyX7mDiw_I6WQYnRsPcqd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4NCBTYWx0ZWRfXxXI/FyHkbbpD
 tdhuLTvZMfRDQ/uvsl9HjJCUjR/T7h8kMxsRUouBgmphmQQSaRmjb+uCFmJ43FdXzf+sCDx14+E
 TBg6B/UWjL4LpmVmNOo9YekQbjS7L+u9AbaMU5k3CWVkb3ArDnIHopEzTQuKLBLbemzwUE5KLev
 Hsi7XKpCJGB4LWfv2hnPM9ON600owln0giaUXFMPhufFsCaa1tzgeP/mxOzlVZCuBN0zYUL9qk4
 Kyagjxgw74832lZEAY4tx+LFB3/59wBHP+/MPAXvHVkP1GCNdbsQ9FTrqaABG72I4e3/5DYt6EC
 FZ+ZIXCli3K1iefs7KhgWeakqxP1622PWJBWV1XZTLO1TXYjPpyMvDZv+A/nW7d8cG6xXHwRI5Z
 aDxKPtAq1/9Whm1G8gdnKpQpcgCCrZVujrv50t3S4d9j0+7OZWnq0urfWBKNmMVqtJZUGjqHViU
 peNAV1L14aLeIYRQfwQ==
X-Proofpoint-ORIG-GUID: 9TQNfjbPZM7JyX7mDiw_I6WQYnRsPcqd
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b188b8f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Rs9AqVQTKjPkQ6QMOGQA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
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

rc4030 translates DMA into the global address_space_memory, and writes to
memory through physical_memory_write. Create a private AddressSpace for
that, from system memory.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
---
 hw/dma/rc4030.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index 546ff67908a..f535bb6c2c8 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -34,7 +34,6 @@
 #include "qemu/log.h"
 #include "qemu/module.h"
 #include "system/address-spaces.h"
-#include "system/physmem.h"
 #include "trace.h"
 #include "qom/object.h"
 
@@ -100,6 +99,7 @@ struct rc4030State {
     /* whole DMA memory region, root of DMA address space */
     IOMMUMemoryRegion dma_mr;
     AddressSpace dma_as;
+    AddressSpace sysmem_as;
 
     MemoryRegion iomem_chipset;
     MemoryRegion iomem_jazzio;
@@ -304,7 +304,8 @@ static void rc4030_write(void *opaque, hwaddr addr, uint64_t data,
         if (s->cache_ltag == 0x80000001 && s->cache_bmask == 0xf0f0f0f) {
             hwaddr dest = s->cache_ptag & ~0x1;
             dest += (s->cache_maint & 0x3) << 3;
-            physical_memory_write(dest, &val, 4);
+            address_space_write(&s->sysmem_as, dest, MEMTXATTRS_UNSPECIFIED,
+                                &val, 4);
         }
         break;
     /* Remote Speed Registers */
@@ -503,7 +504,7 @@ static IOMMUTLBEntry rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
 {
     rc4030State *s = container_of(iommu, rc4030State, dma_mr);
     IOMMUTLBEntry ret = {
-        .target_as = &address_space_memory,
+        .target_as = &s->sysmem_as,
         .iova = addr & ~(DMA_PAGESIZE - 1),
         .translated_addr = 0,
         .addr_mask = DMA_PAGESIZE - 1,
@@ -691,6 +692,7 @@ static void rc4030_realize(DeviceState *dev, Error **errp)
                              TYPE_RC4030_IOMMU_MEMORY_REGION,
                              o, "rc4030.dma", 4 * GiB);
     address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr), "rc4030-dma");
+    address_space_init(&s->sysmem_as, get_system_memory(), "rc4030-sysmem");
 }
 
 static void rc4030_unrealize(DeviceState *dev)
@@ -700,6 +702,7 @@ static void rc4030_unrealize(DeviceState *dev)
     timer_free(s->periodic_timer);
 
     address_space_destroy(&s->dma_as);
+    address_space_destroy(&s->sysmem_as);
     object_unparent(OBJECT(&s->dma_mr));
 }
 
-- 
2.47.3


