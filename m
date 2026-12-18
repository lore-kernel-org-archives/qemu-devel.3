Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FBA606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 20:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=10xengineers.ai header.i=@10xengineers.ai header.a=rsa-sha256 header.s=google header.b=lD8W7ec4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeeUE-00080R-I0; Fri, 18 Dec 2026 15:23:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeUC-0007zY-9a
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:23:28 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <irtaza.hyder@10xengineers.ai>)
 id 1xeeUA-00081g-P9
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 15:23:28 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f47a86637fso13192235ad.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 12:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=10xengineers.ai; s=google; t=1797625405; x=1798230205; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U1Wht8PRvBPMyXjlqhVFxbxWHn37IORYmgNSrI7QJVQ=;
 b=lD8W7ec4sdyq+DD3ZJT3ey37emOh6hf+wLkVuiyii5bvsPA2e22xL+yMBUOwY+eqgA
 0L6qdYfPRUldbfS0fXplIoh/6jCux+tknb/HxqL16G6bAhuEDxGR2NpE5ikdfG6S3rII
 8sfj/RCR8spxBiA+wQokcieTMuFU1b++XLgWRoAsRz5WRBqOXbch1CP6+N7GNi9rYnN9
 GSWIobyFiHxH4v5acZSXprdzMwl52diaQxI/EGfaQR9A9xkY02xwpQOXs9OLTZu/tNgd
 WJApeRs5WlD9UYEm3fKbsNXe8pNFWR2zY1OCQXbz7YzUWJnGMUNafYjrB1JxpKmip9I9
 B4dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625405; x=1798230205;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=U1Wht8PRvBPMyXjlqhVFxbxWHn37IORYmgNSrI7QJVQ=;
 b=0GOqy0q/MryOY2qYF8gqZgF62BBlUlbvGPPWNC9vqijhzj5GQA+jPKkhRN+YeAYr8p
 /9cLGNrYs9ydY7Dvv82xRIQBGnEF+I1YEoJULcbJ5jW675l6Mou36phN7otlVbsosJiH
 x9TOen0Q5eukq0+7lRVHGs7hgTTZBNzWDWOmhsLy7g7QkjDNM8m9laj0grMlqruCFG8n
 P7wz38K2t0qSKHTItBClFv/LfJ7alwWoMVLPCy+AdksjrZiuvdFlaiphiCNSNFFKBOEz
 1orRGkFE4hzkUfAcHAtopLNKdrDja5F40CNZRPjS0+Qz6mnqbDLJ6mQNtvfxReaXeTvq
 ur7g==
X-Gm-Message-State: AB4q+uGtgXFEya0Km7tTuF+eCejS56aj8KKvcYJAN6Inl0GcLa8FqGlR
 CzK6eoYqHaz8+0U/ci6sJGhbsUNK9vuMqUN6jMN3X907gUXKt50YDH++K2VtKp7YGX926DZp/Oh
 fYEmELsl6hA==
X-Gm-Gg: AZFdTZcfOGS49cK7U2epHmfMJhDCPIuyGZ3UX5Jj9xGcrDD1CNnQgj2yYnih2HPqRAN
 gzek4O3a6jH8ZtqXZcraYnOzaXBLzfdbHwmWpmUreF4uhzK8LDQu3d1FQYMGlwEecT0Hr5K33pv
 e1RSGydOIJg4sSHZGKFgBiiMpM70lVMNhowsUpJwzTi6Fh3yvVvrBjt4iRA6VVl5Jdu8IgWdVpM
 JqvJOXFVHYoOkF+wLQE+lC07rRiAnkZFy5me3xFa2bMAHzd4/5tkVm4ZmBLUWoVi7lF6UYRA6DY
 mNXMe2BuROfD0ddfJKnnnQM/p04HQu0RMnBQezaXKU9I72Ktl5YSn0p9veykJv3fl7I9DP2kahh
 Ss4khHUtZ06UfkZ833d+ImK1V15djeS6OY5q03xJYBJfe3Gc6LSB6O8a/MSPdFYfuVCD1JbGR9Y
 RJXr5S0IJatxaBtmIGBvUPmU9GWCoe6Uz4TM2YpxRk/b1TQca332hfRagV2sEcZr2vaDgerDjWq
 I1b2uhoTQpsCu4f1bLXBGJGhvs9PqtuHysHdwytYv2fJ6RCbU8Zrf13hmEORMbgOUIEg60hyR3D
 wV9rJfnSpPwrgPXy9hMGos3M9sHEdh4F9iBJ3Q+K0yqkTlX+0F06HD9JiN8ukggOayCu9UrW9du
 b6tawIsz06lCwDgZRCzfAI7BIomQt4TvYNdU4+T0s4ziLzr1FdGF/RMFt5b738ip2QW4FUH9WvX
 TFMWWn/YyyAUEpgrFAVk+hvhjZrvu4FB7QV9KW8jtF2f7ahJQ=
X-Received: by 2002:a17:903:41c8:b0:2e4:adb3:c776 with SMTP id
 d9443c01a7336-2f548a2ed5fmr66668505ad.24.1797625405317; 
 Fri, 18 Dec 2026 12:23:25 -0800 (PST)
Received: from lpt10xe10.www.tendawifi.com
 (static-host119-73-121-101.link.net.pk. [119.73.121.101])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a293cbsm100739405ad.16.2026.12.18.12.23.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:23:25 -0800 (PST)
From: irtaza-10x <irtaza.hyder@10xengineers.ai>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, alistair.francis@wdc.com, palmer@dabbelt.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 irtaza-10x <irtaza.hyder@10xengineers.ai>
Subject: [PATCH v2 1/2] hw/intc/riscv_aplic: constrain sourcecfg[i].SM write
 values
Date: Sat, 19 Dec 2026 01:22:31 +0500
Message-Id: <20261218202231.563025-2-irtaza.hyder@10xengineers.ai>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
References: <20261218202231.563025-1-irtaza.hyder@10xengineers.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=irtaza.hyder@10xengineers.ai; helo=mail-pl1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V AIA Specification states when sourcecfg.D = 0, sourcecfg.SM
is defined as a 3 bit (2:0) WARL field. SM modes 2 and 3 are reserved
(see Table 7 in AIA Spec).

Updated aplic_write to ignore writing sourcecfg[i].SM when sourcecfg[i].D
is 0 and sourcecfg[i].SM is either 2 or 3. sourcecfg[i].SM falls back to
SM 0 (Inactive). This fallback state was chosen because it is always
supported for field SM.

Patch related to Gitlab issue #5183

Signed-off-by: irtaza-10x <irtaza.hyder@10xengineers.ai>
---
 hw/intc/riscv_aplic.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/hw/intc/riscv_aplic.c b/hw/intc/riscv_aplic.c
index b29a22a455..b35dcf2fdd 100644
--- a/hw/intc/riscv_aplic.c
+++ b/hw/intc/riscv_aplic.c
@@ -763,6 +763,13 @@ static void riscv_aplic_write(void *opaque, hwaddr addr, uint64_t value,
             value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_CHILDIDX_MASK);
         } else {
             value &= (APLIC_SOURCECFG_D | APLIC_SOURCECFG_SM_MASK);
+            /*
+             * Writing reserved SM 2 and 3 when sourcecfg.D = 0 causes
+             * sourcecfg[i].SM to fallback to inactive (SM = 0)
+             */
+            if (value == 2 || value == 3) {
+                value = 0;
+            }
         }
         aplic->sourcecfg[irq] = value;
         if ((aplic->sourcecfg[irq] & APLIC_SOURCECFG_D) ||
-- 
v2: removed resolves tag as recommended by Daniel Henrique Barboza.
2.34.1


