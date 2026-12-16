Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED24606A322
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CAg4nx1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Szsst38U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdr2R-0006gX-1Y; Wed, 16 Dec 2026 10:35:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr12-0005mX-FV
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:11 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdr0z-00073q-BE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 10:34:03 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbESX3506327
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:34:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VmcboKLbXcOypqw0nCpJo9Xmi1fwlN8i4LhZLmAU+0M=; b=CAg4nx1Kj0XGbjGA
 CwU/3j9Pyz1tZjR2GW/nuBmPCJdnis6RYXZvlaCBB8LzuKJ7ULlHK7Wksq4aZyw+
 BbJYn5ts3+XxHfOAnD3ernN1afqIFrjKZa+dioUJ/+1z1ry/HlRewAjQvH3m4bDD
 vUHDYxAh4uB932GGl6Y4LR6SCLeks9BZrRlnJE9zbow5yOZt1uwaFXYb4oWLynng
 UPN554jYbPwwdGcSIkUPYmOSZskgqHh1Z8BNzmpnEOo8Hpj6c7ggUqPDjOwmocTw
 VVnIoQAPgLTs6yvSe0qUgX8HLSk51AcZ5WO7wsXnqrKZHedBqwX00GmgrXc0oAlx
 8tLtvQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7unkk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:34:00 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7cc37ee6562so401241137.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 07:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797435240; x=1798040040; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VmcboKLbXcOypqw0nCpJo9Xmi1fwlN8i4LhZLmAU+0M=;
 b=Szsst38UK3bd0OyfRmm3IpEjFjPjs69N8VA36+xbO0ypbIuWPs+1nlrmdH9e7hO5qy
 T27UtQVvPAzPik3oEbk7Ba4Ku5KZLMNDxMORkQDlksg2dep9oh8/PI7q5uFTYw8IJTo2
 YSrBHHQxbGFvrcdv1SCgYwY8q7if8fu7/OZk9ktThRPUnUWqF6Ivi+lq2b7+yHRm5P5M
 PnT4tFBPss92tYmQwDxz6guf4Sp2SfO3hTRFWaWiVVPoo5Kgwe9/HghQdzbQ8zr7h78d
 x2ZeUO6U9E/h/5y9OBZ+HGg0bLLN1HPfnrxITKgq6AUdgDNTxUvLW/Vk6I4nGVM47lAH
 zEhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435240; x=1798040040;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VmcboKLbXcOypqw0nCpJo9Xmi1fwlN8i4LhZLmAU+0M=;
 b=xYKM9GdhUvJ2Rz7aLW8fv7Un4j9mQMGSK80EKm81wHiyw+b6xfNSbeg/rtXcwyi9lZ
 ohIRznFpJO7/EKjI2TmICMaGloLqqD7v3JZ+h7xxShT+ZVZLqt2BxLURnqKUmZjfrKzm
 6y7N7ujCdYJB5NwjiOeCraYB0yibESNX1QYrjrw1WlT3bakiKSem+JTj2uEcUf05ZiaN
 ersysqKxrK1JIn8m+N+sPZa1wFLk+4bU5UBRV/dB5fZrGB/Ca4YHLYKnaV32sLrOC7+v
 zJXofIaBluAqHAEsRvuaKJQDvaVLetI1jOoa4SyRUbq04DsHIzbWDNJzQlp6yR4wNTD+
 Ye/g==
X-Gm-Message-State: AB4q+uF8E/MWlkxkgKYYDGFSPbIBgEj/p3nWejBTZSWIeIs+rEF2CRi+
 bu7cYxPqM/rJkgpskaMXKd/r4kbw111Nekt+9FnyjH5qIsP3avwemM0V5Zv3IFF8zgQigmIgw58
 GQSoZXTE+eOksyGo5fn1Th4eDC9fm0UmM9bc5JXx1RQzmjEb5JUUooIeHM/owf7rRQJ2p
X-Gm-Gg: AZFdTZcs4A2PSTjERdFR4poRHOdb2SFSMGaM0txG6dR9ztN/X1y8VVaKp69cNztd3ja
 zcKbEDNjdP/e/pC0D/hv/1nZ0O8ys+mHLBWfWEFo2vvBv6UGpCrpru8HukOHAZiEofw1lsWvyiD
 SSZ5Dzm+5nuHWpTky+9MBpN3rZXznKrCg+Eb9qiF1uvygiYWaa0fpWe82dfkz299CNoFAOZg1DR
 NPhZycp8VL0ajBz6eJeTV29MqGnOqL6NcR5tJ2GF2H0E9a63CiEzrIZaeMAPejroBNVGSzLI2le
 fJxzOiar6SefUUCNNvlB8FPokLCX8XonR0wMFqsUHVTYLYUoy6UBQPeCE2SgGWSQ4oaBMOfKW5h
 +4kieko/5VCDdleSfxxmbe+/8MdjnbGl5b5xO1JGrr/EoKX8ypQNBDdPsmBYw7t/6sU/kqtcWcv
 4TmHHG2/OnJBcasFmnWhLANjDw
X-Received: by 2002:a05:6102:9d0:b0:7db:113c:a211 with SMTP id
 ada2fe7eead31-7dbd2496a04mr781991137.13.1797435239649; 
 Wed, 16 Dec 2026 07:33:59 -0800 (PST)
X-Received: by 2002:a05:6102:9d0:b0:7db:113c:a211 with SMTP id
 ada2fe7eead31-7dbd2496a04mr781986137.13.1797435239183; 
 Wed, 16 Dec 2026 07:33:59 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7ec72sm178190505e9.2.2026.12.16.07.33.58
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 07:33:58 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-ppc@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-stable@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH v2 3/5] hw/dma/i8257: Fix transfers in address decrement mode
Date: Wed, 16 Dec 2026 16:33:33 +0100
Message-ID: <20261216153336.84683-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153336.84683-1-philmd@oss.qualcomm.com>
References: <20261216153336.84683-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXy72E/6c8x/O5
 HTggkg+v0UwJyCOSm07fNFr3y8tWHpS/vBuOhzgS+pRkyfdrtf0JFyXmYMV1DQBVEYZvmdmmPsC
 GoqCBvq7ACU/wlZ+1SYd6VO4EiGY6ZAGgooor2tuZss5OCUEU/jiPTne/FvPwK6Hv+2AqtepqP3
 OunFJJmIfOCDydfdMnB5s6D0DMj1Z6y7lUAfv+nxGEOoJye7rr0GjnlI3zlPC+lMfBTvlH/6Dpb
 Y8nRkgnzse+HVQ4LX3MHELdaGyneYulYcZ1Raxv5OiDS0M0Z118aFWDvGz3qLfCFwWoyWHM6WUR
 Lc6ypESm63fvnA175rcq+LHO2xmADWL7EC1eO9h6OARMsW7b9RbArc3GcKd03STFcLz/GRnPZg5
 Ch4htDTxjB+9vJzClbakO9bc20DUMNrQDumeofcQkcK2waWOxE6CTcUUI8ode1xklUtkUwJgjrA
 juuDrH2iv0NJeM5Eq1Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22af68 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=BVYgYA2YrU11kvOgEMcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXyVTlP1Tg/oCA
 g67WdRJhXrPfrn4XFQjR4OKlabp0lioht5H5XHZSuOVpCMcFqI3qj+ozdgIZDOnZNbmVQAYyPSc
 Gp14mRCtJVAjioPrTspsDAUze914GeA=
X-Proofpoint-ORIG-GUID: ERQdl3BGNBaLlQ-rz3VxR3-B_pRHJ6ZD
X-Proofpoint-GUID: ERQdl3BGNBaLlQ-rz3VxR3-B_pRHJ6ZD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061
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

In decrement mode the model started one unit too low and
reordered the data wrongly, corrupting both guest memory
and the caller's buffer.

Access memory one transfer unit at a time, going downwards.

Cc: qemu-stable@nongnu.org
Fixes: 85571bc7415c ("audio merge (malc)")
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/dma/i8257.c | 44 ++++++++++++++++++++------------------------
 1 file changed, 20 insertions(+), 24 deletions(-)

diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index c4feee4d39bf..29e7e93c4e77 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -412,42 +412,38 @@ static hwaddr i8257_dma_addr(I8257State *d, I8257Regs *r, int pos)
 {
     hwaddr addr = ((r->pageh & 0x7f) << 24) | (r->page << 16) | r->now[ADDR];
 
+    if (r->mode & 0x20) {
+        /* The address decrements by transfer unit, not by byte */
+        int off = pos & ((1 << d->dshift) - 1);
+
+        return addr - (pos - off) + off;
+    }
+
     return addr + pos;
 }
 
 static void i8257_dma_rw(I8257State *d, I8257Regs *r,
                          uint8_t *buf, int pos, int len, bool is_write)
 {
-    hwaddr addr = i8257_dma_addr(d, r, 0);
+    int unit = 1 << d->dshift;
+
+    while (len > 0) {
+        hwaddr addr = i8257_dma_addr(d, r, pos);
+        int n = len;
 
-    if (is_write) {
         if (r->mode & 0x20) {
-            int i;
-            uint8_t *p = buf;
-
-            physical_memory_write(addr - pos - len, buf, len);
-            /* What about 16bit transfers? */
-            for (i = 0; i < len; i++) {
-                uint8_t b = p[len - i - 1];
-                p[i] = b;
-            }
-        } else {
-            physical_memory_write(addr + pos, buf, len);
+            n = MIN(n, unit - (pos & (unit - 1)));
         }
-    } else {
-        if (r->mode & 0x20) {
-            int i;
-            uint8_t *p = buf;
 
-            physical_memory_read(addr - pos - len, buf, len);
-            /* What about 16bit transfers? */
-            for (i = 0; i < len >> 1; i++) {
-                uint8_t b = p[len - i - 1];
-                p[i] = b;
-            }
+        if (is_write) {
+            physical_memory_write(addr, buf, n);
         } else {
-            physical_memory_read(addr + pos, buf, len);
+            physical_memory_read(addr, buf, n);
         }
+
+        buf += n;
+        pos += n;
+        len -= n;
     }
 }
 
-- 
2.55.0


