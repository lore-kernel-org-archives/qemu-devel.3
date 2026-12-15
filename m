Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED05606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHinYnLn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdboq-00074W-DU; Tue, 15 Dec 2026 18:20:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdboi-0006w3-8O
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:21 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mattst88@gmail.com>)
 id 1xdbog-00089n-9q
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 18:20:19 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b4e04eda5aso11729557b3.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 15:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797376817; x=1797981617; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/Dj+uePw9xD5mjZfpWEUWGsdRzrokkxcR5stFmFP5cY=;
 b=bHinYnLnj5oBVcVGPpuBm+HaRaxKJXxqMuHeKLXAK0SBTUI92afIIoqmUDamYVZxcu
 7FHnCj5MqHGPFVynrwMQHZ01ITFKsdnLY1DO3VVOdX8F1WEQmqGU8QE9LfCYlbM+F36D
 JpcokaXX3CxZjOl+LPnqctpMP/pQiGaVwuH+Db5rm/AE1LLgT0+gedT/hWIT0X3o1pbe
 roQHIqsIGPW8fZ2IupjKF5wZUJSRG+uUs1dqN9OqB1VZwIqvywSANxPWGwBEMYbDLkZS
 eGkfvGJldkF430UEHSdqjzlOH02wqsojCL60MXElHdSspXuIMzpnbvx1xAtrRonrsEiZ
 JhJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797376817; x=1797981617;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/Dj+uePw9xD5mjZfpWEUWGsdRzrokkxcR5stFmFP5cY=;
 b=GARlLUw7l5POEDxWH5CAkXpkxSsl3f+CiKhizHip9oZs1IVNb89pNXpbxq3vrepN1N
 G0n+2kn+8bl2XzbDzb7zm6PWgN9U3nMP2wztQzkixIVAswm+fvIamW/1VdJcDjcEK9v4
 VAgilSVHcAVe/C8BZBaLEvNyGwtkPqql4PoETr5Jc3ggu8k6zufFQEQ2Rd7RMKweTF0B
 ojk5e93E7xY9ak4a/MHKxN/Q474F3N9YwN2iNIWp00som9QUX3ii1Y3z2eQIG1t88OoA
 m6M7boer+H29rLQjdqnpzHewuHfnvAn0mpqmm+RyToZO4KTaJ53or35iXvbRAd60Z/BD
 klDQ==
X-Gm-Message-State: AB4q+uHrpsKkJDCZihGHUj1X6wFev0pVVybZltv4i9Idwu6YaD1t7QEQ
 bIzBH443VEBAlTMZqZb/79EawPJKsliifjMSmQ98PhwOoIAB00FvugZ0rSNPawWo+Efs0Q==
X-Gm-Gg: AZFdTZck13fgqwSC57eysKXpGDnKH6xOh2E7Rtv5BeOgkmVKoA6QbkdGdYHtStqtXqU
 NTEts/GmWu9bGaUjBbpwGoqchMxkgBV8ZAjnHttnP+kCAIOlF1Jd1QE/JVJCZnJEPpEwGpbtZ9t
 H8ErxBXQWfFOFq6KAXonJC3MOkhL68/VG9xY4AdrgVMdLtlLCCFwtqvN8TOUv2wY/l9Qe1hpu5Y
 ztPY2VhbJKY/GkGJh2qNXQoSdZQoTgFnmyV4uLjGNCvjt9LoQAc0TN99kDoog/G8QrPwhFWb09Z
 0/uXJu8/9KVG0y6t3sG7dAfxGtJQsm+iHzyFnpNPq6nlIHfE3LCeaT+CDto02p2LXQ6Jd8m6bmV
 4bSNlIMDSAk1EQ5ChE4wZzNhkdEQJX8D2+x6AhAWWujvyS+4qVdpDxbYV9sJEo6Z84qwMfbUVvf
 mE7vp6l2W1/N7z0wiV82izPRtnHs9DXYh6nssoJEDU4YcP0m9G7FqBIajDlhw4f48PGqPmkroyv
 qbBe61iiI0SFvbGb3WwlwgcXK1rw++yh2JRBjZRwwkmEOBSgNBXMWzSSEoV3/9PiCRDKUJmPzbX
 utwGPSfVSeQp+pxoGJFYs2ycG/rz5+Vm5j/H2SP9zTUpUyA/83kpSm4LknkfvQqb2rkwfvSPEVW
 RNyCPiqOWyKAGSDQO3R0z4z/KXzJbjjV66kKm3zoq7vaxA89DY3IgCWzsoBtqdyI=
X-Received: by 2002:a05:690c:c18a:b0:8ab:436f:6e77 with SMTP id
 00721157ae682-8b7bb1b6c4amr2451457b3.55.1797376816999; 
 Tue, 15 Dec 2026 15:20:16 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b7a84492e4sm16232877b3.16.2026.12.15.15.20.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 15:20:15 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 18:20:05 -0500
Subject: [PATCH v7 09/11] target/alpha: Keep SWCR trap disables after a
 direct FPCR write
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-alpha-fpcr-status-s-v7-9-9724d5f78f6c@gmail.com>
References: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
In-Reply-To: <20261215-alpha-fpcr-status-s-v7-0-9724d5f78f6c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3113; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ydsRrftqEUoQzSASAmnGF8pdxYlXnknanpneBrSiNWc=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVT8v2Zp/euvu5dMXteNkte5yL1knedXqx61Kuorzie
 8HXTca8HR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHNNrxYjw6Tg8rrXWa
 vvf+Goi9kWedjpiFdon1Fl2cWVrR9/XIr312BkePntYdWcm7+Vphrp6Vk9Ubs3yfbdnz3q9d8aq
 2eymNyfyw8A
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=mattst88@gmail.com; helo=mail-yw1-x112c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

Under Linux, an exception on a /S instruction traps for software
completion if its trap disable bit in the FPCR is clear. The kernel
completes the instruction and sends SIGFPE only if the exception is
enabled in the SWCR, which only osf_setsysinfo(SSI_IEEE_FP_CONTROL)
changes.

linux-user takes the trap enables from the FPCR alone, so a program
that writes the FPCR with mt_fpcr and leaves a disable bit clear gets a
SIGFPE that it would not get on Linux. Treat an exception that SWCR
disables as disabled as well.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 target/alpha/helper.c            | 18 +++++++++++++-----
 tests/tcg/alpha/test-underflow.c |  9 +++++++++
 2 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/target/alpha/helper.c b/target/alpha/helper.c
index 55c7782b4d..9e534a0720 100644
--- a/target/alpha/helper.c
+++ b/target/alpha/helper.c
@@ -70,6 +70,7 @@ void cpu_alpha_store_fpcr(CPUAlphaState *env, uint64_t val)
     };
 
     uint32_t fpcr = val >> 32;
+    uint32_t disabled = fpcr;
     uint32_t t = 0;
 
     /* Record the raw value before adjusting for linux-user.  */
@@ -91,13 +92,20 @@ void cpu_alpha_store_fpcr(CPUAlphaState *env, uint64_t val)
      * Add FPCR_IOV to fpcr_exc_enable so that it is handled identically.
      */
     t |= CONVERT_BIT(soft_fpcr, FPCR_INVD, FPCR_IOV);
+
+    /*
+     * The kernel completes a trapping /S insn and signals only the
+     * exceptions that SWCR enables. Writing the FPCR directly does not
+     * change SWCR, so an exception it disables stays disabled.
+     */
+    disabled |= soft_fpcr;
 #endif
 
-    t |= CONVERT_BIT(fpcr, FPCR_INED, FPCR_INE);
-    t |= CONVERT_BIT(fpcr, FPCR_UNFD, FPCR_UNF);
-    t |= CONVERT_BIT(fpcr, FPCR_OVFD, FPCR_OVF);
-    t |= CONVERT_BIT(fpcr, FPCR_DZED, FPCR_DZE);
-    t |= CONVERT_BIT(fpcr, FPCR_INVD, FPCR_INV);
+    t |= CONVERT_BIT(disabled, FPCR_INED, FPCR_INE);
+    t |= CONVERT_BIT(disabled, FPCR_UNFD, FPCR_UNF);
+    t |= CONVERT_BIT(disabled, FPCR_OVFD, FPCR_OVF);
+    t |= CONVERT_BIT(disabled, FPCR_DZED, FPCR_DZE);
+    t |= CONVERT_BIT(disabled, FPCR_INVD, FPCR_INV);
 
     env->fpcr_exc_enable = ~t & FPCR_STATUS_MASK;
 
diff --git a/tests/tcg/alpha/test-underflow.c b/tests/tcg/alpha/test-underflow.c
index 6ab4928d24..a65f615117 100644
--- a/tests/tcg/alpha/test-underflow.c
+++ b/tests/tcg/alpha/test-underflow.c
@@ -62,6 +62,7 @@ OP(mult, "mult")
 OP(divt_d, "divt/d")
 OP(mulg, "mulg")
 OP(addt, "addt")
+OP(addt_sui, "addt/sui")
 
 static void check(const char *name, uint64_t r, uint64_t want_r,
                   uint64_t want_exc)
@@ -114,6 +115,14 @@ int main(void)
         failed = 1;
     }
 
+    /*
+     * Clearing INED in the FPCR does not enable the trap: SWCR still
+     * disables it, so the kernel records inexact without a signal.
+     */
+    set_fpcr(FPCR_DYN_NORMAL);
+    r = addt_sui(D_ONE, 0x3c30000000000000ULL);
+    check("addt/sui inexact", r, D_ONE, FPCR_INE);
+
     puts(failed ? "FAILED" : "OK");
     return failed;
 }

-- 
2.56.1


