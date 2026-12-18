Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB13606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Bpn8Omc+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaWD-0003M5-Li; Fri, 18 Dec 2026 11:09:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV8-00010X-Au
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:17 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaV5-0001eJ-6K
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:08:10 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd8154f27bso18212995e9.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797610085; x=1798214885; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ULaCHtxXEC7s4o93tLNnVh4XrE8+nIRI0cWHQg8M120=;
 b=Bpn8Omc+HFEnRWW2dzeTp/O7ROthuZtCTLe5TwbY+r2aHHitDH+tpnK/F/Gh3RfRFL
 jGFlKxT6zdEPf+EpVUMbTqRKcuRxYxPYxNIL+p3Qxt3k3uPDryHTg1BOFaOgjyaJ5UUB
 a/5YXeHQcj/OgXFjNtVV2XmMQLheFN5xSjEAdEI+seSL6GbatrTj16gqnsretg4RPpEi
 Yfe1nNblgAlNWxR0sDjXdDyzwPCzRILe3z+zg5KZ1Kad4H26sYE04QYewuzPLLP/h1Re
 1IXwB+dEiTiDhSiOg7hhXxVYjSzh0500880CT0lpKQ1uCFc5XcA3vxnLlrn2x9nJIQvl
 hiSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797610085; x=1798214885;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ULaCHtxXEC7s4o93tLNnVh4XrE8+nIRI0cWHQg8M120=;
 b=yBVPyPWXFXTpSh2jY4yudzYmgNU3nITFyunhyGe6bYhFElKdhqcPJXFsNFia2LH/EB
 P2TmkrsZgKflpr0CJT5DD9I/Ij57C1dKJS9C7T4ij+LQk9F8IffJd9BrbbZEK1A7lHvQ
 JWA8rvUWQIXd/0p3AMBdRtt7t9nk8/Mh2An9hMAK9GyVCiMDw2oDLaxkTtTFh0AB3u8f
 nVd26riu4H+4EW79reTPftsX2lYY/9Q1wbMRwXpvEQGNf1P6yp2FUVXdMx7THO33t3Rc
 KlncDYEylRiz+IlbU7MQ1Ol4S6OytzhQSX2Z5TLuMt3GPR3US8YgVIf0bkE9Ea2vadGl
 Alyg==
X-Gm-Message-State: AB4q+uFQHxLaSk1LSkfAzPhr/RC8FMEO/jN50v40otPy9Ei1bdZl+BjI
 gsp9ryTQyQClN/YlrxOTsr01qVze8wjrP+JvfAwJx85LWCWKOsxXxsaqNM1TbCejK+oCVRfcQ0k
 6il6WW8o=
X-Gm-Gg: AZFdTZcbRSdGMZWnhi+FQrEt1c1jqzhU3lRKEHWThkymGDfefeUkklhpDE5ESCG1LrM
 w9dPi7AALmG4i/08x+9i32XX0numIguSkmi+mtBhDyL/VXxgFukXuW/aPqZQ6NjpwxqzBxWmDTt
 gctYQ4wsYbLiVRTlSpKcZhMrGHygfKwJleIKoJolizW++gdTflqjL5Azil1vc38/9i1wha8HiCK
 YUjdnebFqtTnAWTrTF8BvBs2FHnKCtqWfJKGHk3baCueXEecExRQuNTAxEK2UEbxU4i39ByyTA+
 KoFmgoXXReuCo0fSnZLX/AjbORW/Lzj8IFfK+/1v1c2plW+Y00dcW0OGq2UWKDk2FJAMDMi96g1
 ex1+xSkD6ZOQKwFovkoeEJGkuV+PPkw2+moE9aziyjqC7HjeK9CMOgyaxIgFFf0aSEDKJ87711/
 Q+n/NhF0Fm7JLgtiEFOIGy18s0pSjz/dzchEu88MLmOrT/VzLPVyZPuhMchWuMHr4SjuabJB7a+
 c1eot86uNrEQmmHupz9cfzXLgzvREKULN18z13OVf/Ga+dazntiQDiT+SOGz9QLVw/VkkPcIXi9
 gm0hFVrZrJlexRP5neEQp4rVyPAfUWWcrJ3ZIeXo3wdydSNXQhAqWkWYr08b41KYyfmDlz3jhmC
 HWQg7taczz+2OKCdztnjqoA/diSV7t6fqMj2s8fU4VG0lXYkBM/NFfdgIcI/yMyGnH4OeexBOwe
 vU
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id
 5b1f17b1804b1-4bda5f4d43emr44830645e9.17.1797610084667; 
 Fri, 18 Dec 2026 08:08:04 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm6371875e9.4.2026.12.18.08.08.03
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:08:04 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-devel@nongnu.org
Subject: [PULL 28/42] hw/arm/smmuv3: Guard stream table register writes
Date: Fri, 18 Dec 2026 16:07:22 +0000
Message-ID: <20261218160736.656188-29-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218160736.656188-1-peter.maydell@linaro.org>
References: <20261218160736.656188-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Tang <tangtao1634@phytium.com.cn>

Ignore writes to STRTAB_BASE and STRTAB_BASE_CFG while SMMUEN is set.
This is permitted in SMMUv3.1 and earlier and required in SMMUv3.2 and
later. The model updates CR0ACK synchronously with CR0, so no separate
transition check is needed.

Mask reserved bits in STRTAB_BASE for both 64-bit writes and writes to
its 32-bit halves. Shift the mask when handling the high half.

Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Message-id: 20261215034315.2845346-5-tangtao1634@phytium.com.cn
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/arm/smmuv3-common.h |  2 ++
 hw/arm/smmuv3.c                | 29 ++++++++++++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/include/hw/arm/smmuv3-common.h b/include/hw/arm/smmuv3-common.h
index 4609975edf9..d6f506cc668 100644
--- a/include/hw/arm/smmuv3-common.h
+++ b/include/hw/arm/smmuv3-common.h
@@ -411,6 +411,8 @@ REG32(EVENTQ_IRQ_CFG2,     0xbc)
 
 #define A_IDREGS           0xfd0
 
+#define SMMU_STRTAB_BASE_RESERVED       0x40FFFFFFFFFFFFC0
+
 /* Commands */
 
 typedef enum SMMUCommandType {
diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
index d50f1deb39d..f3e77098f6c 100644
--- a/hw/arm/smmuv3.c
+++ b/hw/arm/smmuv3.c
@@ -1615,7 +1615,14 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
     case A_GERROR_IRQ_CFG0:
         return MEMTX_OK;
     case A_STRTAB_BASE:
-        s->strtab_base = data;
+        if (smmu_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "STRTAB_BASE write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        /* Clear reserved bits according to spec */
+        s->strtab_base = data & SMMU_STRTAB_BASE_RESERVED;
         return MEMTX_OK;
     case A_CMDQ_BASE:
         s->cmdq.base = data;
@@ -1697,12 +1704,32 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
         }
         break;
     case A_STRTAB_BASE: /* 64b */
+        if (smmu_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "STRTAB_BASE write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        data &= SMMU_STRTAB_BASE_RESERVED;
         s->strtab_base = deposit64(s->strtab_base, 0, 32, data);
         break;
     case A_STRTAB_BASE + 4:
+        if (smmu_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "STRTAB_BASE + 4 write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
+        data &= SMMU_STRTAB_BASE_RESERVED >> 32;
         s->strtab_base = deposit64(s->strtab_base, 32, 32, data);
         break;
     case A_STRTAB_BASE_CFG:
+        if (smmu_enabled(s)) {
+            qemu_log_mask(LOG_GUEST_ERROR,
+                          "STRTAB_BASE_CFG write ignored: register is RO\n");
+            return MEMTX_OK;
+        }
+
         s->strtab_base_cfg = data;
         if (FIELD_EX32(data, STRTAB_BASE_CFG, FMT) == 1) {
             s->sid_split = FIELD_EX32(data, STRTAB_BASE_CFG, SPLIT);
-- 
2.43.0


