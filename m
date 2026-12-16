Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E494F606A324
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRajIteI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OidU3/b7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdq16-0002yR-Db; Wed, 16 Dec 2026 09:30:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0a-0002ak-8w
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:36 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0W-0002vc-9b
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 09:29:31 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbgub900176
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:29:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 PEHwzRQUWSLlKT/3PSLviEgV1g5oHpx/aBhZwQqEv5M=; b=jRajIteIferbeSEP
 bhd3LxWA1N0JWZ8N3KRHic/OdP68pIw0yAQCLR4SJQ9PmVjv1mM3pHsj5+811xQU
 VYs779k1VfgVIk0DkN8AoZsYijf1gW27LUSmUYmjux3dEYLOYM4TUc5y+xf4BNXY
 4VqDET9ZS8qd739LU5WnekJ7Ce7bA4BJ7oii2adGi4ULFVYBOr+Gh/QquUWl4kmA
 4P+txJtXXPyxX8H69uLuN4oJZ9y0UXCJ3BOUfA7QH9qh9kH9oV4BwjQkeY3u7X3K
 VAskEhXNu54n4Ebw4q2uMumxjfwYHg85SYu9f6QJOMdDvKPP2/O35ra/DSauODOp
 xDwgpQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1t8vd-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 14:29:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a12a786133so1263829241.2
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 06:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431366; x=1798036166; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PEHwzRQUWSLlKT/3PSLviEgV1g5oHpx/aBhZwQqEv5M=;
 b=OidU3/b7KLR/8Y7vPtw5yUxG83dZQ3/lv6MCPfoDYimuVpfX1yHYAs0Mcb0Zyk7xAc
 ScaZJynb+RzA3Ii6sFfzofjgNqNK9RKEIqbX39FXAYAJ1jaTBSGDn8ha90LIJHf8mCgT
 sJCDyLnupEfI6NrGmJ/WYD/+R8NGCvAocsspkEfX2TbvW+14keYpOdUytuWaRekg3IWg
 1SPxfAnYl38EOAw4CbPUKfOZ8ARopYFVVmQLhZIJazJcUBjjDzzdid30TcJE39NgI11N
 nrLRDHIbRwO22Q2KbxtaeTj7oIgJWb+33f0adPHL7hSeB5k7h9jYG/4zV7CZlfq9+INm
 lQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431366; x=1798036166;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PEHwzRQUWSLlKT/3PSLviEgV1g5oHpx/aBhZwQqEv5M=;
 b=z1vVYBxKmqcW5SLaF1d4kKYw6wG1uZPAxE8AJ6+/wRM459vf+coWfaMmGda/xSjzOr
 VRug7cNx3ZPpc9MySaUN6ZHcqR/Kr2y4pkxmnyGhglLo+p7ltKBiyve/taMx3YA/3Qsl
 bwVBx4tCSTy6/eQefLdFw208CerJlAr/ZeHT5SDzCfBKisdEo0mFwpShXRCL2iQ/KyW3
 PW3XrZlPYfImpwD+cqzG8HXoYpIX/RMU6jtbz75yngPvt0DQZ0ulAva7Kv2q4VVJC02u
 L8SLaufhfWcSs9TQ5XiiS5oSOepawAobW1qDrjIN/RuVnFqsRGKm/s8wF1c9mzJ+J+k3
 7D0w==
X-Gm-Message-State: AB4q+uGs0McwUi5xV93eduGuplOsiTotrgrEsiuQnrBPuasdjuy1dKvy
 tpAZNSvGzpyLglIA6M7+hq+WRB5Bq0TaO3hlJlxX9mLJiBHbiVKbqzfq1xpNNKaoiBm5yigVbMT
 qGVXRjis4LaYaZN+cOhOOOf7vjAnxHtCSKvxLV5i7gjI+Ld22D1qhm9tanwH6B0m0scfh
X-Gm-Gg: AZFdTZchOKkNkgpOO4TJTy/UdiIngjv8p0uhe823XYjsrlKSkvgS/0IlS6H37jycAHo
 Hig0gHXD6CP4ffKc/2Wv/s4RVuGwPWEo9jSOc/Co5r+64+SBHQVR8BFe5R6mV02aMSmvsnkpGdq
 V8cmiTOaujfYWccxzgDDHOwtuuDcPxUhsgFIY88L+4j5TfS5lGDLFvJWoUA6+9+VDbJg5XtL+kR
 GcWuwfrmrgOj5r5BNEG8E529oRyRePqLdAuNWrYeIYTn0iADt0RvNNI/UxVEkG2zPPTJ0QdC0uE
 DhhkcETSJo2sXF1N73M0WKIsyP+jqtYxVGrEW03dnRzsgJz2FbQkzsfX0rHWQUx+PBnaWWfEcVA
 YiltIlpOXOgADkpHYTu+wAsrdhWMp0yMLQXt0wcFfr6Sp/DCMlvkTWwBWbaDMsl6zZKwOId0tyY
 KfehKmmC/C2J2aPLc6K8e8gYT9
X-Received: by 2002:a05:6102:d90:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7dbd259f929mr1031426137.13.1797431365666; 
 Wed, 16 Dec 2026 06:29:25 -0800 (PST)
X-Received: by 2002:a05:6102:d90:b0:7db:bc7d:9bbc with SMTP id
 ada2fe7eead31-7dbd259f929mr1031406137.13.1797431365047; 
 Wed, 16 Dec 2026 06:29:25 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8970ebdesm135780255e9.2.2026.12.16.06.29.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 06:29:24 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 3/3] hw/arm/omap1: Remove McBSP I2S codec support
Date: Wed, 16 Dec 2026 15:29:01 +0100
Message-ID: <20261216142901.61930-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216142901.61930-1-philmd@oss.qualcomm.com>
References: <20261216142901.61930-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX+eaF5s1u7D2b
 v7dKtVIPsiFYQVPLA/Az8aGgR0s9q9Qe/M5HHJsJaPp7n15udPF6HnrUrdDAs86EUKTWELk1kOB
 VNz7l+y+ljtYXaOztqVuIKfI8p3/lJtMZVZTOm45LW3gUOMnyOCvLjifwl6TGl3a5MshV2/TZag
 x7en3H0a3PZMgj6Omk81QRbuRcvlKtEn4ehMSnU9+bgh1wZCx4jcyabWwzz8KVaIPsArfFLpV9I
 Z1vduWND3ujL22pqfWSdlaGJkLLQ9Y7oPgd7KcE61lqtlPtGAT7GBVWuCxt/zbYycgM0my0w7G+
 MVLG70Nc68lyYCB3hHTrzETTQ68O8zLFTHQghOSvwiYyqST0PvOEzriBOV6A4Ogz28+WdzQvobi
 lwNEmxY7A+tYkIhLTp7GpCJCMDBag31H0WmrYEsqJIUBN2IX0f6AsY7oqFq1EsSV+EPPQhVJ++i
 lcNi4EoE1B6gv7dd7RQ==
X-Proofpoint-ORIG-GUID: frkBKMyt0f3Ws3aTo9ryeTLQmy-c2Xze
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX/XwKXJ+XyZow
 5HWEkiVQBjbtql22OtVR73WJ/BNL8nT/TxTQynJBuY+1tY4CRhf1LL3zz7KKYY8ID9aALmUr+rl
 IXnIiTrFrNX0tvN4HqQxGpzYRuyXqtg=
X-Proofpoint-GUID: frkBKMyt0f3Ws3aTo9ryeTLQmy-c2Xze
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22a046 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Kio7ut1Q1tHxO43AqlEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

The SX1 board never attaches a codec. Last omap_mcbsp_i2s_attach()
caller was removed in commit 6af139c385bf ("hw/arm: Remove 'cheetah'
machine").

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/arm/omap.h   | 27 ---------------
 include/qemu/typedefs.h |  1 -
 hw/arm/omap1.c          | 76 +++--------------------------------------
 3 files changed, 5 insertions(+), 99 deletions(-)

diff --git a/include/hw/arm/omap.h b/include/hw/arm/omap.h
index 9f744ac5e41e..28eab483e27a 100644
--- a/include/hw/arm/omap.h
+++ b/include/hw/arm/omap.h
@@ -266,33 +266,6 @@ struct omap_mpuio_s;
 
 struct omap_uwire_s;
 
-struct I2SCodec {
-    void *opaque;
-
-    /* The CPU can call this if it is generating the clock signal on the
-     * i2s port.  The CODEC can ignore it if it is set up as a clock
-     * master and generates its own clock.  */
-    void (*set_rate)(void *opaque, int in, int out);
-
-    void (*tx_swallow)(void *opaque);
-    qemu_irq rx_swallow;
-    qemu_irq tx_start;
-
-    int tx_rate;
-    int cts;
-    int rx_rate;
-    int rts;
-
-    struct i2s_fifo_s {
-        uint8_t *fifo;
-        int len;
-        int start;
-        int size;
-    } in, out;
-};
-struct omap_mcbsp_s;
-void omap_mcbsp_i2s_attach(struct omap_mcbsp_s *s, I2SCodec *slave);
-
 /* omap_lcdc.c */
 struct omap_lcd_panel_s;
 void omap_lcdc_reset(struct omap_lcd_panel_s *s);
diff --git a/include/qemu/typedefs.h b/include/qemu/typedefs.h
index 488d2556670f..4843e276abcb 100644
--- a/include/qemu/typedefs.h
+++ b/include/qemu/typedefs.h
@@ -56,7 +56,6 @@ typedef struct FWCfgState FWCfgState;
 typedef struct GuestPhysBlockList GuestPhysBlockList;
 typedef struct HostMemoryBackend HostMemoryBackend;
 typedef struct I2CBus I2CBus;
-typedef struct I2SCodec I2SCodec;
 typedef struct IgvmCfg IgvmCfg;
 typedef struct IOMMUMemoryRegion IOMMUMemoryRegion;
 typedef struct ISABus ISABus;
diff --git a/hw/arm/omap1.c b/hw/arm/omap1.c
index 0f78cbd41049..46f35fcd222d 100644
--- a/hw/arm/omap1.c
+++ b/hw/arm/omap1.c
@@ -2863,7 +2863,6 @@ struct omap_mcbsp_s {
     int tx_req;
     int rx_req;
 
-    I2SCodec *codec;
     QEMUTimer *source_timer;
     QEMUTimer *sink_timer;
 };
@@ -2932,12 +2931,7 @@ static void omap_mcbsp_source_tick(void *opaque)
 
 static void omap_mcbsp_rx_start(struct omap_mcbsp_s *s)
 {
-    if (!s->codec || !s->codec->rts)
-        omap_mcbsp_source_tick(s);
-    else if (s->codec->in.len) {
-        s->rx_req = s->codec->in.len;
-        omap_mcbsp_rx_newdata(s);
-    }
+    omap_mcbsp_source_tick(s);
 }
 
 static void omap_mcbsp_rx_stop(struct omap_mcbsp_s *s)
@@ -2979,12 +2973,7 @@ static void omap_mcbsp_sink_tick(void *opaque)
 
 static void omap_mcbsp_tx_start(struct omap_mcbsp_s *s)
 {
-    if (!s->codec || !s->codec->cts)
-        omap_mcbsp_sink_tick(s);
-    else if (s->codec->out.size) {
-        s->tx_req = s->codec->out.size;
-        omap_mcbsp_tx_newdata(s);
-    }
+    omap_mcbsp_sink_tick(s);
 }
 
 static void omap_mcbsp_tx_done(struct omap_mcbsp_s *s)
@@ -2992,8 +2981,6 @@ static void omap_mcbsp_tx_done(struct omap_mcbsp_s *s)
     s->spcr[1] &= ~(1 << 1);                /* XRDY */
     qemu_irq_lower(s->txdrq);
     omap_mcbsp_intr_update(s);
-    if (s->codec && s->codec->cts)
-        s->codec->tx_swallow(s->codec->opaque);
 }
 
 static void omap_mcbsp_tx_stop(struct omap_mcbsp_s *s)
@@ -3017,9 +3004,7 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
                 if (~s->pcr & (1 << 7))                 /* SCLKME */
                     rx_rate = cpu_rate /
                             ((s->srgr[0] & 0xff) + 1);  /* CLKGDV */
-            } else
-                if (s->codec)
-                    rx_rate = s->codec->rx_rate;
+            }
         }
 
         if (s->spcr[1] & (1 << 0)) {                    /* XRST */
@@ -3028,9 +3013,7 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
                 if (~s->pcr & (1 << 7))                 /* SCLKME */
                     tx_rate = cpu_rate /
                             ((s->srgr[0] & 0xff) + 1);  /* CLKGDV */
-            } else
-                if (s->codec)
-                    tx_rate = s->codec->tx_rate;
+            }
         }
     }
     prev_tx_rate = s->tx_rate;
@@ -3038,9 +3021,6 @@ static void omap_mcbsp_req_update(struct omap_mcbsp_s *s)
     s->tx_rate = tx_rate;
     s->rx_rate = rx_rate;
 
-    if (s->codec)
-        s->codec->set_rate(s->codec->opaque, rx_rate, tx_rate);
-
     if (!prev_tx_rate && tx_rate)
         omap_mcbsp_tx_start(s);
     else if (s->tx_rate && !tx_rate)
@@ -3076,12 +3056,7 @@ static uint64_t omap_mcbsp_read(void *opaque, hwaddr addr,
             omap_mcbsp_rx_done(s);
         } else {
             s->tx_req -= 2;
-            if (s->codec && s->codec->in.len >= 2) {
-                ret = s->codec->in.fifo[s->codec->in.start ++] << 8;
-                ret |= s->codec->in.fifo[s->codec->in.start ++];
-                s->codec->in.len -= 2;
-            } else
-                ret = 0x0000;
+            ret = 0x0000;
             if (!s->tx_req)
                 omap_mcbsp_rx_done(s);
             return ret;
@@ -3171,10 +3146,6 @@ static void omap_mcbsp_writeh(void *opaque, hwaddr addr,
     case 0x06:  /* DXR1 */
         if (s->tx_req > 1) {
             s->tx_req -= 2;
-            if (s->codec && s->codec->cts) {
-                s->codec->out.fifo[s->codec->out.len ++] = (value >> 8) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] = (value >> 0) & 0xff;
-            }
             if (s->tx_req < 2)
                 omap_mcbsp_tx_done(s);
         } else {
@@ -3309,16 +3280,6 @@ static void omap_mcbsp_writew(void *opaque, hwaddr addr,
             return;
         if (s->tx_req > 3) {
             s->tx_req -= 4;
-            if (s->codec && s->codec->cts) {
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 24) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 16) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 8) & 0xff;
-                s->codec->out.fifo[s->codec->out.len ++] =
-                        (value >> 0) & 0xff;
-            }
             if (s->tx_req < 4)
                 omap_mcbsp_tx_done(s);
         } else {
@@ -3393,33 +3354,6 @@ static struct omap_mcbsp_s *omap_mcbsp_init(MemoryRegion *system_memory,
     return s;
 }
 
-static void omap_mcbsp_i2s_swallow(void *opaque, int line, int level)
-{
-    struct omap_mcbsp_s *s = opaque;
-
-    if (s->rx_rate) {
-        s->rx_req = s->codec->in.len;
-        omap_mcbsp_rx_newdata(s);
-    }
-}
-
-static void omap_mcbsp_i2s_start(void *opaque, int line, int level)
-{
-    struct omap_mcbsp_s *s = opaque;
-
-    if (s->tx_rate) {
-        s->tx_req = s->codec->out.size;
-        omap_mcbsp_tx_newdata(s);
-    }
-}
-
-void omap_mcbsp_i2s_attach(struct omap_mcbsp_s *s, I2SCodec *slave)
-{
-    s->codec = slave;
-    slave->rx_swallow = qemu_allocate_irq(omap_mcbsp_i2s_swallow, s, 0);
-    slave->tx_start = qemu_allocate_irq(omap_mcbsp_i2s_start, s, 0);
-}
-
 /* LED Pulse Generators */
 struct omap_lpg_s {
     MemoryRegion iomem;
-- 
2.55.0


