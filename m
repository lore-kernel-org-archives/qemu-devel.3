Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38F9606A322
	for <qemu-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp94vqsh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZttn-0004KI-9A; Sat, 05 Dec 2026 12:50:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZttj-0004I8-4G
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 12:50:11 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nicksampanis@gmail.com>)
 id 1xZtth-0003DE-DD
 for qemu-devel@nongnu.org; Sat, 05 Dec 2026 12:50:10 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1701975f8f.2
 for <qemu-devel@nongnu.org>; Sat, 05 Dec 2026 09:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796493008; x=1797097808; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z13lEMHPyvYzchF2Us0AzuU7hlZ7VU2RM8es4ujTTnQ=;
 b=Jp94vqsh20pXaXplqhFwztprTZR/jwTjx9n8PGOfEK4ZRShirk0YczV968Q4vhh3M9
 eHM3Hg6fF8xB9O9g5MEWML4ZExukjhP4mgIQCSKMlQglPe79Aw2oSZ/nfNyygjFmE+Ed
 ORy3idqKKDPZXelgDx03PptaZiAcM2/ZqZjPxm1m4VCFDfBIDPVpoEqVnZAh93fAmyA4
 3XiRYb5lxgVePUctfIdBNaC2yHkDRu0FnUll6Cjq7UyHPbiRUBQKlxPoR6/kFXoco/Ff
 2Igze3U4EwbEr/xYQxf2GeR3jnvVDYtY0nvVnAGCNl/U9IdVkfj/QmxrvGy04aO9738d
 mOog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796493008; x=1797097808;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z13lEMHPyvYzchF2Us0AzuU7hlZ7VU2RM8es4ujTTnQ=;
 b=xCMM7/dBggUjwk7gBJnuCAA4U781xesDoHWLUeP3pVTrYHqZs59N0n3105P+1Szb03
 gahxzxFjcQ5NBCRCXYc2snw4Vh81fzjxXyTugFbvUqffdMw8cFlvXcFe7cUeuUTh1TaO
 ht8lAdwaGLLIO4z71WfH3xOun+EocBL1r9D7goYr3RrH5ZO6BOmPqZxewcXNk6zY01A4
 Kk3tYMVX3+SpMR7PTT1UvW8wQGRG9eL+eVxBFljbcf4QK2VSTYNXOO3UOA0TtfYdVNXx
 6EKnnee4Ka+jI9H9AJiC75JCQ0tg6yB0Fe8N+gq5Bn01UI1c+/92j2tqZF+nNEHPED0j
 5EBg==
X-Gm-Message-State: AB4q+uGWcIrNP7/D4lwJYyNbUKUh2im9sLfSROio+QKgFUfw41wMZ+JS
 m9mGeS+K5l9/loJCT86PExTjreUw3SMiDMtwNjz15wYbmEXGkInhIGX/bILbx7UGGFIciw==
X-Gm-Gg: AZFdTZcstDrf9S3O5BWNOfCXM6TkzYGwQutOZNrL0eUJIiwB8CywXF/bccs6/XO6l50
 iu5kBUH0B2fuStxhiLSj3HJPw4YhZOqbJmJ/PAK4/eEm4nymnAgEElPwhOTDUC44PkcRM1YwZpj
 uOy6dhT2KZR6UuJvd8ZAsF5p5dPFEu8qpq25tPJFlRYi+iidHNztVDyppOp9nf317l8G8EUDLFD
 LqKqfMXgGDpvzyKjRW7IJ29QrXnxhyfzgyIno1nzIruqLY3euE1MuYHevUrn+ziMdDgqf1pPlQv
 jbaxDo6BWpZFqHohOoBCUT78Z6CTISAdiGQ9SQ6y5Fhq+YucOxqrUjn+aVO6a9wHZykfaVEOa9w
 WCDkIQr1B7BgMdniFqlj/KDdsOvKWLEogP3KLD0AhIlEh5HsBcM3kOR2az5yP3WxQe7Dchde5AU
 OEsF3KjqFyEGf9g+8t/zzAk3mZtaWn0hZ68Vcy7nirhxjcbbVj9Wd0JezyOahrH4nof8QafA6js
 keK6bschzVjgnViSPSyt9Bgfr+M5Cz+1hJyzXk5DbVhm6FW26LeBGhdooLYYePbpg9er14zCXmg
 3NyuJJa/x8H8sulRjxgJLvAVLOsmlhMNUVPhtNHgVgI1bxaUz1x1+9zu4c2eyUlCd9p9oSPYH1R
 FXENS
X-Received: by 2002:a05:6000:24c7:b0:48e:f47:273c with SMTP id
 ffacd0b85a97d-4d1e263e9f3mr11423572f8f.8.1796493007679; 
 Sat, 05 Dec 2026 09:50:07 -0800 (PST)
Received: from DESKTOP-ECOGLG7 (ppp079166142084.access.hol.gr. [79.166.142.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad349sm11513443f8f.16.2026.12.05.09.50.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 09:50:07 -0800 (PST)
From: Nick Sampanis <nicksampanis@gmail.com>
X-Google-Original-From: Nick Sampanis <Nicksampanis@gmail.com>
To: qemu-devel@nongnu.org
Cc: Nick Sampanis <Nicksampanis@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
Subject: [PATCH 2/2] target/i386/tcg: reject non-canonical WRMSR to address
 MSRs
Date: Sat,  5 Dec 2026 19:49:53 +0200
Message-ID: <20261205174954.1453-3-Nicksampanis@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261205174954.1453-1-Nicksampanis@gmail.com>
References: <20261205174954.1453-1-Nicksampanis@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=nicksampanis@gmail.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Per SDM Vol. 3A 4.5.3, WRMSR checks CPU canonicality independent of
the current paging mode, using cpu_x86_virtual_addr_width() rather
than the paging-mode width used for WRFSBASE/WRGSBASE. SDM Vol. 3A
§3.4.4 also requires canonical addresses for FS.base, GS.base, and
IA32_KERNEL_GS_BASE, and SDM Vol. 2 lists #GP(0) for non-canonical
WRMSR writes to IA32_DS_AREA, IA32_FS_BASE, IA32_GS_BASE,
IA32_KERNEL_GS_BASE, IA32_LSTAR, IA32_SYSENTER_EIP, and
IA32_SYSENTER_ESP.

In misc_helper.c, check x86_is_canonical() in the LSTAR, FS_BASE,
GS_BASE, and KERNEL_GS_BASE cases and, on non-canonical values, go to
the existing error path, which raises #GP(0). Leave FMASK unchanged
since it is not an address. Additional MSRs from 4.5.3 and Vol. 2
(such as DS_AREA, SYSENTER_EIP, SYSENTER_ESP, BNDCFGS, CET SSP MSRs,
RTIT_ADDRn, and UINTR MSRs) are deferred to a separate change; CSTAR is
omitted pending verification against the AMD APM.

Signed-off-by: Nick Sampanis <Nicksampanis@gmail.com>
---
 target/i386/tcg/system/misc_helper.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/target/i386/tcg/system/misc_helper.c b/target/i386/tcg/system/misc_helper.c
index a77da599da..3d305ff5ec 100644
--- a/target/i386/tcg/system/misc_helper.c
+++ b/target/i386/tcg/system/misc_helper.c
@@ -211,6 +211,9 @@ void HELPER(wrmsr)(CPUX86State *env)
         break;
 #ifdef TARGET_X86_64
     case MSR_LSTAR:
+        if (!x86_is_canonical(val, cpu_x86_virtual_addr_width(env))) {
+            goto error;
+        }
         env->lstar = val;
         break;
     case MSR_CSTAR:
@@ -220,12 +223,21 @@ void HELPER(wrmsr)(CPUX86State *env)
         env->fmask = val;
         break;
     case MSR_FSBASE:
+        if (!x86_is_canonical(val, cpu_x86_virtual_addr_width(env))) {
+            goto error;
+        }
         env->segs[R_FS].base = val;
         break;
     case MSR_GSBASE:
+        if (!x86_is_canonical(val, cpu_x86_virtual_addr_width(env))) {
+            goto error;
+        }
         env->segs[R_GS].base = val;
         break;
     case MSR_KERNELGSBASE:
+        if (!x86_is_canonical(val, cpu_x86_virtual_addr_width(env))) {
+            goto error;
+        }
         env->kernelgsbase = val;
         break;
 #endif
-- 
2.51.0.windows.2


