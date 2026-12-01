Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B31606A332
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 11:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pi0eS6ky
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYM1C-0003UH-9G; Tue, 01 Dec 2026 06:27:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYM19-0003T7-Hq
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:27:27 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xYM17-0008RO-Ep
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 06:27:27 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso103882005e9.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 03:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796124443; x=1796729243; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RTmOS99C7Pea2BnbxA5pPiXI313VKCgzNtrn5fcUbfE=;
 b=pi0eS6kygTx60zmn+3/3M20Kui/C8tBPyIshx8ElrGixOHUqsOLnokjLk50oKTiHN9
 MyRVKPRK3jhNIrmrAsoS3y/L3+klHMWBDZI6ZY7tRsl3MwPOufsLkOO103NJ7G9drJrL
 kbbmxCknmlw9rYeriFe2YWDdYCCKJ+IEhWTChyRNZsKFIaeJLciUICpHGsAVhtvD/PKq
 OmE/t1gdsIQj9rvoXErx4oXhu3pqbIf8lfRa2s+9/U5ggDGV6G5F8dh3llyyqHMZF6CH
 +127xTeu1mul2k40NSQR4mtkKqBSukNOTFw6ax1hP4UdSrd8skU+9PezifbAhDKG2cW8
 ptVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124443; x=1796729243;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RTmOS99C7Pea2BnbxA5pPiXI313VKCgzNtrn5fcUbfE=;
 b=LFEkISGiP7O0VAzmEEO51AXidXV6Z6trnMuqYT17BSnLH8gqxKfDF+L9a2owx8u5sn
 3RqDEw4zJcjY1ZkdoYd3jQ0DI9hi6L5BXS4ouxzJ0RvKh04Wh7rO5X4dI4YlxdUUp9KB
 beOBPnJDOca7MqHgncegzgp0W82cSQrF5MHpS7s0clnKva1PANgAK9+6xOz0XMjzKL7P
 YMbM9eJUcqtxeV6x2w9PjCteuInZcvfhO8flaxvbL7gJpdF9P2u58ZD3KT9CpapkkPfI
 ZRm5UUUehTTZrff3bhUjXlmu/fbKj97gAFDei75rnnL/8idgSmB51ZQLs6HkvdUKJGxs
 Kh1g==
X-Gm-Message-State: APuU4Z8I8vtEwUKny02G/7vG/MzdKpAbh9RjzugT+DHn00I4+l29L7aw
 tA0uyOYjDtiqkniwTp+jXIAsC+095CHiKm2jC/0lczz7meoDc1aoNopdXFDbmQ==
X-Gm-Gg: AZFdTZeyqWRoqVhi/11plmCkvIkU0RoJwITk0Pbc8TD/gjehbgnmQVzafgDpDkqTqVP
 lnq2xG/mlnCohh6KXLbhcn2Y66IDtpf/MOUq1UrFTL4LPYwIoa20CPMIVOTQgFfRgV04SUdI8J2
 zPwobSK4Rkrc6dXWMWO5qpmqakNVO4qYlzJd7ifZqbX9vV+WlnTKoEEQu9e35Wp57LolAjlrSwm
 0kcTv4FxmXoizdcsfreRRGiMFY0kkkJn3szAzfcZtsUqTT3KZU2BSZg9asciHZ0b8A6AV8aeAOM
 /KQqWYDXVEqNeYtokbBRmIgBnwACP2Si47lB5IWfzNmh5TPtLIxGLvV0Rx222snIEgnxGccMvvH
 bbCqsR5oN1Pta4w2nJNqvTnzA132gWNye3gzypvVYwDVrntQ7G2vUwkBiKOyd2q6JZYPdlQ2lg8
 dNJJR4a3cripRV5M2WF7WVhCLPCRbg0gE/uda5S1HezNjuFIb4gNMdhtU39qmJjZA1EU5J637PE
 Pu9R2oTfSMSpR8Q0x+XlxvwDveQtkWyFHZVRxr6Fus9ggQkFOlxzTcII0JyKCrGPB/aW+mH/P2h
 4LaWPrxUwV0I0jm2Qzf/TLEWzGNrqy8y5w==
X-Received: by 2002:a05:600c:4f07:b0:4bb:5dbf:af06 with SMTP id
 5b1f17b1804b1-4bb88804d58mr835418445e9.9.1796124443034; 
 Tue, 01 Dec 2026 03:27:23 -0800 (PST)
Received: from ehlo.thunderbird.net ([62.214.191.67])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm1119022475e9.3.2026.12.01.03.27.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 03:27:22 -0800 (PST)
Date: Tue, 01 Dec 2026 11:27:08 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
CC: Jean-Christophe Dubois <jcd@tribudubois.net>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_for-11=2E2=5D_hw/watchdog/wdt=5Fimx2=3A_Fix?=
 =?US-ASCII?Q?_migration_when_pretimeout-support_not_enabled?=
In-Reply-To: <20261116114641.1799526-1-peter.maydell@linaro.org>
References: <20261116114641.1799526-1-peter.maydell@linaro.org>
Message-ID: <94080B33-8976-43C3-A6FA-55BF5380577F@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=shentey@gmail.com; helo=mail-wm1-x32e.google.com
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 16=2E November 2026 11:46:41 UTC schrieb Peter Maydell <peter=2Emaydell@=
linaro=2Eorg>:
>The wdt_imx2 device has optional support for pretimeouts, which are
>present on most i=2EMX SoCs but not on i=2EMX31=2E  If the QOM property
>'pretimeout-support' is not set to true then we don't create the
>ptimer associated with that feature=2E  However, the migration vmstate
>unconditionally lists that ptimer, with the result that trying to
>save the vmstate of an i=2EMX31-based machine like "kzm" will hit an
>assertion=2E
>
>Move the migration of 'itimer' into its own subsection which we only
>send when pretimeout support is enabled=2E
>
>This bug has existed in the code for a long time, but it was hidden
>until commit d9abd0253be ("hw/watchdog/wdt_imx2: Remove redundant
>attributes)" because a bug in the VMSTATE_PTIMER() macro together
>with the fact that the vmstate_imx2_wdt version_id was 0 meant that
>we weren't trying to migrate the device's ptimers at all, and so
>we avoided the assertion (but didn't migrate correctly)=2E
>
>This is a migration compatibility break for this device, but it isn't
>used in any versioned machine types, and we've already decided to
>break compat on it this release cycle=2E
>
>Fixes: daca13d495a11 ("hw/watchdog: Implement full i=2EMX watchdog suppor=
t")
>Resolves: https://gitlab=2Ecom/qemu-project/qemu/-/work_items/4876
>Signed-off-by: Peter Maydell <peter=2Emaydell@linaro=2Eorg>

Sorry for missing this patxh so far=2E The approach LGTM=2E

Acked-by: Bernhard Beschow <shentey@gmail=2Ecom>
>---
>Based-on: 20261106163657=2E3825938-1-peter=2Emaydell@linaro=2Eorg
>("Fix 'version' arg of VMSTATE_PTIMER")
> -- the patch in that which sets minimum_version_id to 1 in
>    the wdt_imx2 vmstate would otherwise be a conflict
>---
> hw/watchdog/wdt_imx2=2Ec | 28 +++++++++++++++++++++++++---
> 1 file changed, 25 insertions(+), 3 deletions(-)
>
>diff --git a/hw/watchdog/wdt_imx2=2Ec b/hw/watchdog/wdt_imx2=2Ec
>index abb8edfae25=2E=2Eb4196de7021 100644
>--- a/hw/watchdog/wdt_imx2=2Ec
>+++ b/hw/watchdog/wdt_imx2=2Ec
>@@ -221,13 +221,31 @@ static const MemoryRegionOps imx2_wdt_ops =3D {
>     },
> };
>=20
>-static const VMStateDescription vmstate_imx2_wdt =3D {
>-    =2Ename =3D "imx2=2Ewdt",
>+static bool pretimeout_state_needed(void *opaque)
>+{
>+    /* The itimer is only present if pretimeout-support is enabled */
>+    IMX2WdtState *s =3D opaque;
>+
>+    return s->pretimeout_support;
>+}
>+
>+static const VMStateDescription vmstate_imx2_wdt_pretimeout =3D {
>+    =2Ename =3D "imx2=2Ewdt/pretimeout",
>     =2Eversion_id =3D 1,
>     =2Eminimum_version_id =3D 1,
>+    =2Eneeded =3D pretimeout_state_needed,
>+    =2Efields =3D (const VMStateField[]) {
>+        VMSTATE_PTIMER(itimer, IMX2WdtState),
>+        VMSTATE_END_OF_LIST()
>+    }
>+};
>+
>+static const VMStateDescription vmstate_imx2_wdt =3D {
>+    =2Ename =3D "imx2=2Ewdt",
>+    =2Eversion_id =3D 2,
>+    =2Eminimum_version_id =3D 2,
>     =2Efields =3D (const VMStateField[]) {
>         VMSTATE_PTIMER(timer, IMX2WdtState),
>-        VMSTATE_PTIMER(itimer, IMX2WdtState),
>         VMSTATE_BOOL(wicr_locked, IMX2WdtState),
>         VMSTATE_BOOL(wcr_locked, IMX2WdtState),
>         VMSTATE_UINT16(wcr, IMX2WdtState),
>@@ -236,6 +254,10 @@ static const VMStateDescription vmstate_imx2_wdt =3D=
 {
>         VMSTATE_UINT16(wmcr, IMX2WdtState),
>         VMSTATE_UINT16(wicr, IMX2WdtState),
>         VMSTATE_END_OF_LIST()
>+    },
>+    =2Esubsections =3D (const VMStateDescription * const []) {
>+        &vmstate_imx2_wdt_pretimeout,
>+        NULL
>     }
> };
>=20

