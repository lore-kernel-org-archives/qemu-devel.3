Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B42606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0s0mHdb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZXAY-0006SP-Iz; Fri, 04 Dec 2026 12:34:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA7-0006PC-8U
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:36 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZXA5-0003S4-LS
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 12:33:34 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-18818daa3e7so1409501c88.0
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 09:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796405612; x=1797010412; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FBIHPQN++H/Vx96w5+wpYCJxQr6uxcfWYIoIhUVjbas=;
 b=Z0s0mHdbt/GAIlUfEJSonPNdrCZ0pqBIGUwk2LzOIHnHlyyACKbwZ68b/K/qfyaFwS
 Ohn3ep4TNMpHzB3UtQ6t+GCplsKmZ7yHY32Pmw1e5aPSeUhgi3rYwuhN1ptvCYwCtbpl
 thS2HHNYixVi0BIU30F0eUJI2xXhSxroM2NEqUuT+DzZFea1SZLnS6xOP0tWQrC7Xsz4
 V0TXMEdz6zJkMSoR23QfrYlwUlH3LwhpbQShZt3r1hdKs74KpCvKCrkUoaaTUR4XP+Bd
 YxtE82z7kb6O5Bls9lyKQuoJLNZ/T58cYqeHHCpxPSCihTxs8RhC/yGO6GrQ0+Kiaxuz
 XsHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405612; x=1797010412;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FBIHPQN++H/Vx96w5+wpYCJxQr6uxcfWYIoIhUVjbas=;
 b=ojN7ozO1+G6KH/RhZVLS3UAUh8A56nb5i4bwPuRQqVTaDOkfOYXTRq+lzmq4tV/kr1
 iYQY+qIoe9vAOoG792V3d0tTdEKTVOLG/2Pl7oGqUpN6z06dFkjulgQo5MtBwGFKs/5r
 VLDzaPX4V3wT9QmFBb7ZIKqrJ89KXHSRxTLGqxkaq7BgnW14Sb379fSzuuWBb9Zwt4GE
 0OhER1YyTnVHkBtxNZOzb3ha+pkHViDxQJ5mGdAZMNRSXMPcjLTqUeyZzHXeIklOYmtI
 rwIZ/m2XIOOrRWsyv+L/rqPSGvLukPzI4SLLGd0H/+EukvgdeAzhcpLSyrMEyxT/bGGk
 7y4g==
X-Gm-Message-State: APuU4Z9oanboOc2MzjCxVYQAtOkklX6diJiok9N13z5/Hchxo8477dwy
 oponXx++bmwyq31LzlyxfacjtgL7Hd2fSQMVexYL01ctIofVPM3GXf9coa0qaz6BpD9yxw==
X-Gm-Gg: AZFdTZf8ngiFaH41x4u1nrtRn4DAOiDVGH+gMKATBCh4hCPecfQ+THvkr0d/zO5SBXU
 KEnBuLK9pfpToEFgov1kGZyp9UtQ4XIzCV0cwjFy9ds1P2sjHEwBf5b7mNwNnYSwP7d3L2s5MYV
 v7PYwjl8gSpbJkQg4sAjf200V8N7dldPhhVfGz2MwcLNwR3sqYxMDSxPhCBifUFHmCj1PVwQ1ju
 DbameYzJ8NoGuum2dikKJli9Gxu13TLBSviN0QJSti+7OceG4wAnhrEyznnZAVWtr4WsWTS5iUn
 JJ3qMm7oQf0vuQeouAfySZCTWwbyHEKUn6APRFzPkcJOTWbPdFL6/7d090knFjelTkwr8W5MoVW
 hxgqvhD7XhgZFnVn2Y56bxM5H4vcJRXUWfTtAwqEr5PHRKrty8mMcwaSbi0Bo+S9iZPDqjQ3ygd
 OxOaUaILmfe6Hck9X7seQ/euKciU5394cwoNvtr4VsV1mFWbK6ExZU7SmrJgQzx9YN+qMZOMiei
 CEXQ3Qev347M6IK4AXYXQOhkfVRn/kZzxvESnueLgTmpBxvAi5tjI+Nrxz3fqUFbL4LZdBFXws1
 8StB6WGcJhObFYhh3UdnpwRqkSJt8tbPyNVjpJsqyULYAUXOgbGlyQcD23BZVA==
X-Received: by 2002:a05:7022:3b82:b0:1b5:aa3f:5eda with SMTP id
 a92af1059eb24-1b5d70f2a52mr2501477c88.13.1796405611557; 
 Fri, 04 Dec 2026 09:33:31 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm8776562c88.1.2026.12.04.09.33.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:33:31 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH v2 1/2] target/arm: Move TLBI RIPAS2{,
 L}E1OS to tlbirange_reginfo[]
Date: Sat,  5 Dec 2026 01:33:24 +0800
Message-ID: <20261204173325.2007500-2-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204173325.2007500-1-boxzxd@gmail.com>
References: <20261204173325.2007500-1-boxzxd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x1229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS (and their nXS variants) are
range-based TLB invalidation instructions defined by FEAT_TLBIRANGE,
not FEAT_TLBIOS alone. Placing them in tlbios_reginfo[] exposed them
on CPUs implementing FEAT_TLBIOS without FEAT_TLBIRANGE.

Move both definitions from tlbios_reginfo[] into tlbirange_reginfo[].

Fixes: 7113d618505b ("target/arm: Add support for FEAT_TLBIOS")
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/tcg/tlb-insns.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index b24eb57788..1ebc73d931 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -1106,10 +1106,16 @@ static const ARMCPRegInfo tlbirange_reginfo[] = {
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 2,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
+      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_RIPAS2LE1", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 6,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
+      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
    { .name = "TLBI_RVAE2OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 5, .opc2 = 1,
       .access = PL2_W,
@@ -1220,15 +1226,9 @@ static const ARMCPRegInfo tlbios_reginfo[] = {
     { .name = "TLBI_IPAS2E1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 0,
       .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_IPAS2LE1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 4,
       .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
     { .name = "TLBI_ALLE3OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 6, .crn = 8, .crm = 1, .opc2 = 0,
       .access = PL3_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
-- 
2.43.0


