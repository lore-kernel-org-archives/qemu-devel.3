Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B63606A68F
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=orciKPUQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYODL-0005Ts-3C; Tue, 01 Dec 2026 08:48:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <matthew.leach@collabora.com>)
 id 1xYLoi-0001Lt-6U
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:14:36 -0500
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <matthew.leach@collabora.com>)
 id 1xYLog-0001yO-0b
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:14:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796123668;
 bh=rwRyJEJvyoZJaZnxiZsosVbED6xmCYyUnOirwKLyJ9o=;
 h=From:Date:Subject:To:Cc:From;
 b=orciKPUQxNFBxxZEGB6H3e0+CnfremIAOb7+Zp5oRpGUMbOcV251BXRzbhyx6r9fD
 LdA9xkBm90Xop5Heee2BbiOHIxHLeTVCXgwGBDRrnrOJJ2bOrP+qHVrJLFLiZMu8cG
 m72vBotvNUKbSf0Eo6D5IxVDd89A8zUmgEhUnY0SZ/WUzHgAotgSvYpxLfJUHaIyzb
 IBvlHgC6Q0uF4WVnsjy4NKq44A2MwTxXGt9S+VLbIdtQWW2cDX3YdsbjGdhRr5F+dp
 nnZD00YW10eSTbWmZfeh7WGqu1wBrj44GYivw/MR2n+4G0vz1QSpe4ViqQ+fszzHhq
 94QABeUFhnuiQ==
Received: from [192.168.1.156] (unknown [100.64.0.56])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: mattl)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id D669017E0E04;
 Tue, 01 Dec 2026 12:14:27 +0100 (CET)
From: Matthew Leach <matthew.leach@collabora.com>
Date: Tue, 01 Dec 2026 11:14:20 +0000
Subject: [PATCH] target/i386: fix CR4.OSXSAVE reserved mask for pure xsave CPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-cr4-xsave-feature-flag-fix-v1-1-0c08005af893@collabora.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw6CQAyF4VchXdtkZoIovopxMZeCNQZNC4SE8
 O5WWJ18Z/GvoCRMCrdqBaGZlT+DwZ8qyM849IRczBBcaHxwHrPUuGicCTuK4yS279hjxwum1tV
 Nac/pUq5gga+Q3Xv8/jisU3pRHv9F2LYf+E7Apn4AAAA=
X-Change-ID: 20261201-cr4-xsave-feature-flag-fix-b9046d95b7d8
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>, 
 Matthew Leach <matthew.leach@collabora.com>
X-Mailer: b4 0.15.2
Received-SPF: pass client-ip=2a01:4f8:201:9162::2;
 envelope-from=matthew.leach@collabora.com; helo=bali.collaboradmins.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 08:48:08 -0500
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

When running the qemu64,+xsave CPU under TCG, the CR4 reserved mask is
set incorrectly. The OSXSAVE bit is marked as reserved based off XSAVE
extended features CPUID leaf having any bits set. For a qemu64,+xsave
CPU, none of those extended features are enabled and therefore the
OSXSAVE bit is incorrectly treated as reserved.

Set the CR4.OSXSAVE bit as reserved based upon the CPUID Feature
information leaf, ECX bit 26.

Signed-off-by: Matthew Leach <matthew.leach@collabora.com>
---
This can be easily reproduced with:

qemu-system-x86_64 -cpu qemu64,+xsave -nographic -kernel <bzImage> -append "console=ttyS0"

Linux then gets stuck when trying to set CR4.OSXSAVE during early boot.
This patch fixes that boot hang.
---
 target/i386/cpu.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/i386/cpu.h b/target/i386/cpu.h
index 3945e90371..6e336abe00 100644
--- a/target/i386/cpu.h
+++ b/target/i386/cpu.h
@@ -3074,7 +3074,7 @@ static inline bool hyperv_feat_enabled(X86CPU *cpu, int feat)
 static inline uint64_t cr4_reserved_bits(CPUX86State *env)
 {
     uint64_t reserved_bits = CR4_RESERVED_MASK;
-    if (!env->features[FEAT_XSAVE]) {
+    if (!(env->features[FEAT_1_ECX] & CPUID_EXT_XSAVE)) {
         reserved_bits |= CR4_OSXSAVE_MASK;
     }
     if (!(env->features[FEAT_7_0_EBX] & CPUID_7_0_EBX_SMEP)) {

---
base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
change-id: 20261201-cr4-xsave-feature-flag-fix-b9046d95b7d8

Best regards,
--  
Matt


