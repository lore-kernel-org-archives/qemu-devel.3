Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF46E606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gHBQK9Wo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qdvmxaw7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr2J-0006Pd-LG; Wed, 16 Dec 2026 10:35:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr0z-0005lv-76
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:08 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr0w-0006E6-IR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:00 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbGnt3909926
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nqHeFlctFpEEJuhsW4RVOALXoa7/C1B6yRiSRub2NiA=; b=gHBQK9WokfqsNwmy
 DGHDy3GFxMv1U8lIuaVkaeMbL38TFScomx0S2mWx6d2u5FWtUNLk1jeto6IoNOyr
 +Prm6mk/02EP66JGGpxU9v13hBAXAplRie8wk46eLW8ct1EKsvI+zWFSfsVZZeMf
 4YYezCU8ekHfQ+VModIWGRjFhPflt1/6V7/KJXLNsrUsDAEaaGhg6Fx/3DyC/Sn9
 1DwOgV9r9rfnKUqpUfFZKHbXNhwo8C4WVKZb2tW6Y//Nw3A8daS4aXez39sHRUw/
 Boa7ZX4BwUeAE2/x5CoRZckT2j/ft7Q1VomnrL5DqrRjm1lWg1LNC+Rjl5Jp9o4p
 LhvWkA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh3d30-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:33:53 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7cc06b9ca9eso267639137.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797435233; x=1798040033; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nqHeFlctFpEEJuhsW4RVOALXoa7/C1B6yRiSRub2NiA=;
 b=Qdvmxaw7H3AdsApTblsy8GRxY6x9YFMmItmvteyIMv9SNPzL5v0TCEsiBquYCqjwkS
 WfvmoExjsQRLyVHezgHGf5s0RHnGRXzt5mZVjHdTBssH8AzZEfkkdYzNqgCAV+UMptUN
 0cwvb8Jb3iiBP0DULbvKDtaH9Zms/evCMwzRVsGaZpbyuazZx3PkaenR/4EqI2T8e2p6
 QzEVpd0JXf/WsKEHp1nPVsQu47ZpTUH7ib19XYkN+BUtBPZ5PN3fKdYSJfB8Wdx7ELKW
 QgrGqWBpesMiH5U5f+am6JPXRH+a6ZM3UXxkJxS3TizIrbOLkWvIbJ2zi+9SyYeRNQZL
 gcgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435233; x=1798040033;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nqHeFlctFpEEJuhsW4RVOALXoa7/C1B6yRiSRub2NiA=;
 b=rTnrHfoug1SR916Prvog11k+PSHn7NeU+LfTfUKEsOOuI2/j4hoG0RFFDEiQAgeOgY
 AitlCiwcmy6kGCFo4pdf5PG5vDqxklXIUK5k6McmyZ9W+ab1lNxQZ0utkUmQLeniY4kJ
 HFvllLC2EvfkfFqGxPzTZN2bvedfm0295QaUZn03FoG8hNLMDeaGhBJXnLPMD6oGYZex
 LC/h5rH12btySoYF6LL9n/LGjVvTzsjxGESx2emSZlm375bnDHdFHWCVEPC3W+LaxnjW
 hAAkkCKDJcHULiicE7o+D3+qQPC/JXbFBVKSHPH3J8Zb2IC0JbxL7KzNcybn5cbVoCMJ
 qVAQ==
X-Gm-Message-State: AB4q+uFRFtmCMly5W1cALm/Qervu8YPn635ASVbg5AlHRYQK6wiZVu9+
 K4gOeFiYD9HKMscG0/vIysjJoqqWtlGTu/vKjv687jwz49cEp+LfJ7J8nIzgWNjuzIR1rnbieAf
 LoSo0ySUYcBcvUa512TK11YJSfh71Vv+F1RRakvbthaUVYr3LjpzXBDRYcSCqSMlfPGTy
X-Gm-Gg: AZFdTZeSad32a31uu0igho7vkYHWTjH4aVkR+3IGwPHdUAsWB21W0/cHQCcmkgW1Ybg
 aTwVYTQLcGOBFgaTAbeQGDHWJpW+MVA3sHClQTZQTB+D+hJqb8sd14dIrYmrpYWpXKHWPJSLREb
 v/qgO9u80zVLnj16Kd/6V5flPCtjkftf8wSveGgBHqtw4H4QeNJASVUvJQstgexqqa1eI0KMqYl
 DiRLdpz+01NDsORdwpHrs8NSIx0R5R08HvU//OLZV/9xgFJTtqcosW4dcZOIjwt6aZeSjQhmYqk
 /tUa8dlgB71GLbzdy/J+fCggozAdgGstkUntdaHdDhMnJgDam+csAcpTbs++7fB8moxkaPCrK52
 4CO5sDphdjmupw61wYfcxbfQiyJKyq6vi9c/EDQbMT+L/Z3Gn9AvMbMoppJwWWSj5qFSWJM0bWl
 m7HPut53OJGY0pz0RUNGhcdq6Z
X-Received: by 2002:a05:6102:54a1:b0:7db:d7c:d5e2 with SMTP id
 ada2fe7eead31-7dbd208035amr1008783137.3.1797435232862; 
 Wed, 16 Dec 2026 07:33:52 -0800 (PST)
X-Received: by 2002:a05:6102:54a1:b0:7db:d7c:d5e2 with SMTP id
 ada2fe7eead31-7dbd208035amr1008774137.3.1797435232458; 
 Wed, 16 Dec 2026 07:33:52 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89f134sm7456331f8f.19.2026.12.16.07.33.51
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 07:33:51 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH v2 2/5] hw/dma/i8257: Factor i8257_dma_rw() out
Date: Wed, 16 Dec 2026 16:33:32 +0100
Message-ID: <20261216153336.84683-3-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153336.84683-1-philmd@oss.qualcomm.com>
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 7--ZzmS-46gMsvPoflbAi_9TR5jWGqh7
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22af61 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=sTnb24B9xLgHd_Lk5OcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 7--ZzmS-46gMsvPoflbAi_9TR5jWGqh7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX1tEdqqmHGJD7
 eTNq7WmGx9iRgId2WvNd+zpdOZhWhd6IpGwjyXW9fDk8vxzieSpLJxJ8elgYyKcCK7S5lP5V62+
 Wlzcdd9hfAdnrOKNSHkdHa+eQSdtrPc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX4IIkUqC2hRfq
 8ODBm1Alp+ps5ln6CmG9a8rDI5lb+U391EqP+yLtJpG9yJtPaXFYT/t+ujfurpl8MqQFByjZlVa
 sndqDtSZRFxl57trq2fcwf2+HY/33v/z5+CkZYjv+FZF04KcOOfvt3GH0DOwsS4EXux8gs/+NUJ
 ol9sOZ5fiWkHHlbL8wYCWg2vtIAdQ7oYaz8/AfJggxdlh0HFS4YK2xtuy+V8Mvnx+vMW065rBlG
 hcYRz1M09jG7RzjYhE2tVxr3KfN0nbiehhOE0BruzkqNOaBahTIR2vRiTuixj94zmMY5c5LHuDI
 3bFZzRzDbUhWA+rFw9k0vTv5+PS390JQYMqT/C6kQLRHNjaJV0ePWPG1i9xenTkyc+yLdhK1yyU
 mqGcZEkJYQU22g0sCkowCCGda5Dhve5OXxqw/UefE3rNw3ZUwAu3ggpYfekBEQmZKJukVkQuOoJ
 U2Ar/a1FKtLhkaNcq6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Move the memory accesses of both address modes into a helper,
to prepare fixing decrement mode. No functional change.

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/dma/i8257.c | 66 +++++++++++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 28 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index d9ee8060b904..c4feee4d39bf 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -415,12 +415,47 @@ static hwaddr i8257_dma_addr(I8257State *d, I8257Regs *r, int pos)
     return addr + pos;
 }
 
+static void i8257_dma_rw(I8257State *d, I8257Regs *r,
+                         uint8_t *buf, int pos, int len, bool is_write)
+{
+    hwaddr addr = i8257_dma_addr(d, r, 0);
+
+    if (is_write) {
+        if (r->mode & 0x20) {
+            int i;
+            uint8_t *p = buf;
+
+            physical_memory_write(addr - pos - len, buf, len);
+            /* What about 16bit transfers? */
+            for (i = 0; i < len; i++) {
+                uint8_t b = p[len - i - 1];
+                p[i] = b;
+            }
+        } else {
+            physical_memory_write(addr + pos, buf, len);
+        }
+    } else {
+        if (r->mode & 0x20) {
+            int i;
+            uint8_t *p = buf;
+
+            physical_memory_read(addr - pos - len, buf, len);
+            /* What about 16bit transfers? */
+            for (i = 0; i < len >> 1; i++) {
+                uint8_t b = p[len - i - 1];
+                p[i] = b;
+            }
+        } else {
+            physical_memory_read(addr + pos, buf, len);
+        }
+    }
+}
+
 static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
                                  int len)
 {
     I8257State *d = I8257(obj);
     I8257Regs *r = &d->regs[nchan & 3];
-    hwaddr addr = i8257_dma_addr(d, r, 0);
 
     if (i8257_is_verify_transfer(r)) {
         /*
@@ -439,19 +474,7 @@ static int i8257_dma_read_memory(IsaDma *obj, int nchan, void *buf, int pos,
         return len;
     }
 
-    if (r->mode & 0x20) {
-        int i;
-        uint8_t *p = buf;
-
-        physical_memory_read(addr - pos - len, buf, len);
-        /* What about 16bit transfers? */
-        for (i = 0; i < len >> 1; i++) {
-            uint8_t b = p[len - i - 1];
-            p[i] = b;
-        }
-    }
-    else
-        physical_memory_read(addr + pos, buf, len);
+    i8257_dma_rw(d, r, buf, pos, len, false);
 
     return len;
 }
@@ -461,25 +484,12 @@ static int i8257_dma_write_memory(IsaDma *obj, int nchan, void *buf, int pos,
 {
     I8257State *s = I8257(obj);
     I8257Regs *r = &s->regs[nchan & 3];
-    hwaddr addr = i8257_dma_addr(s, r, 0);
 
     if (i8257_is_verify_transfer(r)) {
         return len;
     }
 
-    if (r->mode & 0x20) {
-        int i;
-        uint8_t *p = buf;
-
-        physical_memory_write(addr - pos - len, buf, len);
-        /* What about 16bit transfers? */
-        for (i = 0; i < len; i++) {
-            uint8_t b = p[len - i - 1];
-            p[i] = b;
-        }
-    }
-    else
-        physical_memory_write(addr + pos, buf, len);
+    i8257_dma_rw(s, r, buf, pos, len, true);
 
     return len;
 }
-- 
2.55.0


