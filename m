Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6611606A325
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 02:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzKeNSOv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xf6p3-0005Xx-IF; Sat, 19 Dec 2026 21:38:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf6p1-0005XJ-Rs
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 21:38:51 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf6oz-0006fU-HC
 for qemu-devel@nongnu.org; Sat, 19 Dec 2026 21:38:51 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38a456f1491so9786776eec.1
 for <qemu-devel@nongnu.org>; Sat, 19 Dec 2026 18:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797734328; x=1798339128; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vTRchO2Fiy9U5G8oaEvVRupXmWYt3Iqh+ROGanX6k70=;
 b=AzKeNSOvtehEVwejYC1upalTINrHDmBENv6YyzHN0EY+Fw3oHIL+0rnkF86hfN9nUn
 QR1GglGJ+YCoN2XoloQ4uMe7ma+XngTlYoHdGEosrjjJDe1NNZg41afhwzajcFVQwgP7
 hOVPBvRp8nFQu35LgHaE4U5dKiwSmJ0AJ+PsniUxF78I8ZcLKpFF7NRgOkHaA5k5ihfP
 l3rDhQWtPxvUS+A9yZuHaOsyWqxDHJWQmjTYmK6DNhGwxc02EM9IRrJysiL+wPS+ZbeT
 3F7815SnTXYv6u2MT74byeXdv6huYXpJlnhC4ZuzCIQKxjYVbdSg2lmyIrBSocwbsUwi
 jwCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797734328; x=1798339128;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vTRchO2Fiy9U5G8oaEvVRupXmWYt3Iqh+ROGanX6k70=;
 b=V3nn8U8Nr6bjhujj6+b4yvaxUVqJ1OcbUpyoWuqAQvIXbX2M5fxH9uVzINej2uanBo
 o0fn0y8DUZ/paJShWJ4yUKBukoNwTyO5/MWAkOtq04kU64RZQL6iFZSdCtSKVMlG9K1c
 mhIoxrKAfx6VqFN7GwsJ1igSR6nWABe4IXirbgJJMBryYNZ3f9S/gaUBmbL8mHP7PgGU
 uPwJkFG3mSMl0HpiMSEHbHcjZN9tc8XP5VLkxxVV5RhirzXqUc6SejV7Qu5nqhU+pliO
 ZRFP9Sdx8445E6OljYxp8VMUT/ITciMzIpT8URLDgTsLEaPkUnOipSg+fNoqlVxhPOlt
 SY/w==
X-Forwarded-Encrypted: i=1;
 AL+hErHBravILBUNZd+TLqnzZRX0RwYpyMxelkwjUycIRU9cNkxOCfJOa/seElu9cjr2N3i3R3zaa6cnV7tl@nongnu.org
X-Gm-Message-State: AB4q+uEbaJjpNXIQBh3Mzwl750G8cFBfdyKJ/4rrBLfXA+fXVFMKxkNf
 rxvJa3F4pI1HgB4XrqeYZSk9AU2dsEYIKiFV9WrJpc7+r5G6+ZJWRu1w
X-Gm-Gg: AZFdTZfe1N3PowZwTkzDxNjWLG6w+T1+A9y8sLuAqse+XOZ3pt3vXVIC0RghkOX7Dwp
 UpPUxNfFLdfDbimLnO7r2BXeSwMckKbFefGCu1xYrUsZ1dvWuTYBHnQwYbmp0qkVJcCy0TkUTeQ
 1xBSnqYilkZOwT25fR/gn4qhq3sT69QP0w3D1hU3nJS5tTKoLJCd875mPhdS2VD8gldZZeOJgy2
 9uK50E1FFrTOGX01a46tXN2EZFRH4NerxnU4RI7CnhnXJ6a+UpLgrJ3Dg6cFevdgaBFFCSsLoI4
 Led9V+3NJz2HK6slJyCOCjHy3w/hgY6djVHOnuIOk40cswgN/BXqNWq26OCedOWtFb4+dlJ6frh
 fW11k9kMGxSZZDZ7B+XVU8w6OaZzGLTy6FsxczdYq0dKC03/TpmMGt33YLjbyAIsUs4ZQRQY/zg
 DAgku459esiqe13xwAHsnp3mSPKvxBrPvFbvfpI+EuFpXL31fUWKAOQ3A/PdGTbzNxw0W4LEnTe
 cn7B/tgpocMv0yXK0aZVMj5xcEf2zDvB8Ku1HIGUDw7ONC/xjB8MBdGa0ZpbgtG0D/FT/Oz1K6R
 +2218TWiOvWcSNNl6cRfK9HLhhbOYaq29Tkk9h2tdx4rO0+Xx0ml2dW+usiLIOnmb1UQn8MPC5b
 PFkflS8M=
X-Received: by 2002:a05:7300:4310:b0:38a:5951:97b7 with SMTP id
 5a478bee46e88-38a99cf62ffmr4702027eec.2.1797734327376; 
 Sat, 19 Dec 2026 18:38:47 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394451sm11439092eec.26.2026.12.19.18.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 18:38:47 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: Michael Tokarev <mjt@tls.msk.ru>,
	qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-stable@nongnu.org
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
Date: Sun, 20 Dec 2026 10:38:43 +0800
Message-ID: <20261220023843.2911649-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3fe2e1c9&#45; a0e4&#45; 4336&#45; 834f&#45;
 8590255f518d@tls.msk.ru>
References: <3fe2e1c9&#45;a0e4&#45;4336&#45;834f&#45;8590255f518d@tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1334.google.com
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

Yes, it is suitable for qemu-stable -- it is a small, self-contained fix
for a Security Extensions isolation bug where Non-secure software can
access GICR_WAKER (including toggling ProcessorSleep) when
GICD_CTLR.DS == 0, with low regression risk.

Thanks for picking it up,
Xudong

