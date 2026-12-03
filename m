Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC00606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 11:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pw4CJzHL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZ4m2-00037d-EE; Thu, 03 Dec 2026 06:14:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4je-00045o-Et
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:27 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jU-00011Y-6t
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 06:12:20 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so12675570f8f.2
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296323; x=1796901123; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6XLB2fz4VJomuDjM6NIUNGPGdo8nk1ihbhiPtewKdok=;
 b=pw4CJzHLpd19Jrgj1TNDRf3ppvjLJPNZkEN2ZorGoGnWFNSp4oxAmpmFLqHDQiFZcJ
 pfSNHh8Adl1yA5k3RJ9mQYeAYr+KpjjFNVChAnJR8ikKbCmB1MMcfxqFCEOcySpov7jN
 ViADNclElas0i8nqGug2stOl5E7YKBjUdTqSCNAcyhXktEC55s8XYDJuqAxvkAyw/4il
 ZlWqoAlKlcZJv+LdlmtaILXj02JVEqLkGT9VLGUfKSKNrqPaIJT7v5DOmWJSDwomS6IH
 js7sRfI+DhXPZftffrxFyuGXpzrrJu4fMiMmjgXnlmDniFglKO7d1b9lhbRF5fpbUo89
 +ZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296323; x=1796901123;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6XLB2fz4VJomuDjM6NIUNGPGdo8nk1ihbhiPtewKdok=;
 b=nixnRUQ75aMZ0vGjEEryh6cjh/87RJk9/nI+Qtj+cygFG6OtY3R35aVsZpnY+iob/T
 bt2ovY1/66ec/yoLy0gYskG3TS79fk6npicMXnvGlM8dSvwoAW99ZD8OjjWVpO1JiUcz
 i/V0ezdMLjjrwgrOE9Y/bBSH3/GLexB1tMzJ1gWzqvVlLfDyWN8GwuDCXRjRplFzRN02
 v4nJ1TbspZfKuUfzJQaluDzI25268hBxqsy+o7yIllaiosFFG2icW5RLUUzjgp565Ogm
 9OemRTLDRPKcs2jm94a0WbrgVvAyB4I326dN51BdXI+9NY0UkxH5AFQzGtt99LcLrdHi
 TMVw==
X-Forwarded-Encrypted: i=1;
 AL+hErGtEBe2tp7BiJ/DMHdXhg9gNDGVPfQ5+k9xGG3x3YfTfWaBBx2Ih8alylESFBfkBuPgyGFfFLl2R5vJ@nongnu.org
X-Gm-Message-State: APuU4Z+Y7ggkB7FGDNIWfiJ+IVFLkr7aNkqA/tUKJFMy1fzGvzuOaJUn
 WseJ+QH0F3zojHDi9oMlKpB18p+u3/CvUPLyAuuKN3Bucp6GCruKsRPQC1cmS13mowI=
X-Gm-Gg: AZFdTZf4piFqwWeUQJAW10hc69Uhvhsz9k0egajXX+wV/WS8o7zvmU38+wClzGhXjQA
 M7hrFq+t4sjts3o/kY2nizKrKe8hKlOQ1s5yLCuLws0j4Ujcu9WJBd17PyxefiRUt0DhtPSXlNu
 o5zcvmP+dMfHsI224OtHsl/3yIbXTTMZgWEX7E9l6rirJfrU9D4sx/mcQrmXbsI6fHMd6O3FaVm
 WMJJZxwTi5XofFRNOqu4nE0Muttmg/3fF+AqqNfxt6Ut3ujOgpuWkAQxtUKIes5U+chr8Li18UY
 /9lI6sS1mnW9vqDL9nfsMFEYkEwv4Y5HbEdSZAnvBW/7Ap89qujiVycmGFSIKSLDYixekLhDxf9
 dj8nPQBOJ6TuGr/K0/fpY3vs4+UQa8kDaOIFNq/iYdBBb2jx3XW5rxv+iN68athD4+kpQT7M/tA
 LaaqThX4va5YSE8c6Lu1/fPQjWo7S6rh2kHXtsVCFcz2kjSnRKE9cqTYBB0dzGr+D+3eAcgt/ZT
 kGtwTh3XG1lliJwYfqI6r1kHHe5mK2z/z/w5mOXlnTK6FfvU8RaHjTn3TYePnRhIt2Bew1sjE36
 M0i4QQH66mzvK9mlIWZFWcXLUequHq8Oop60CONZKkrPLjmuAV4GRzg+xhw8vto1O4Y4p/2gjuJ
 giEHRRdbsl3eVWQVPOhhQZG/Wk7f9pc8TnQ==
X-Received: by 2002:a05:6000:2c05:b0:4a9:df02:6040 with SMTP id
 ffacd0b85a97d-4abaac57bf5mr79212302f8f.3.1796296323327; 
 Thu, 03 Dec 2026 03:12:03 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:02 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 41/77] hw/intc/arm_gicv5: Correct offset for IRS_VMT_STATUSR
Date: Thu,  3 Dec 2026 11:10:42 +0000
Message-ID: <20261203111118.1380524-42-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A typo in the definition of IRS_VMT_STATUSR made its offset 0x124
instead of the correct 0x214. This was harmless for our initial
EL1-only GICv5, where the register doesn't exist, but needs to be
fixed for virtualization support.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_regs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
index c504d8642d7..997444a0195 100644
--- a/include/hw/intc/arm_gicv5_regs.h
+++ b/include/hw/intc/arm_gicv5_regs.h
@@ -149,7 +149,7 @@ REG32(IRS_VMT_CFGR, 0x210)
     FIELD(IRS_VMT_CFGR, VM_ID_BITS, 0, 5)
     FIELD(IRS_VMT_CFGR, STRUCTURE, 16, 1)
 
-REG32(IRS_VMT_STATUSR, 0x124)
+REG32(IRS_VMT_STATUSR, 0x214)
     FIELD(IRS_VMT_STATUSR, IDLE, 0, 1)
 
 REG64(IRS_VPE_SELR, 0x240)
-- 
2.43.0


