Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEA0606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTOV6O6/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPQc-0002oS-Bg; Sat, 12 Dec 2026 10:54:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xcPQU-0002l2-Cf
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:54:23 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shentey@gmail.com>) id 1xcPQS-0005sv-6A
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:54:21 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso1390570f8f.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797090858; x=1797695658; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Alb6zlQ4pdlvqLNX8quxUEbOljbvVWWLhnI5by9RGLs=;
 b=aTOV6O6/mKvB7q42SwmSvEp2uO7i3t/N1GqaVKm63VEuadYjcbgw70sjJ9GkkLjoLZ
 gR80+zkylg0AcB6YHZVZ8+IgTzeFcpxbgrS2Hb2yFbtwDrfcwi+mjLnxfz6nKE5sEsCg
 MZkZRbJE06DqgNh1PE//Ui/s3c39Blm8XQrpRViTjndzV5mF1IA9JVsiocQGO4CckDxj
 sHeIhDBP5asgI8hNnBN9oOfnpjhHb9KIkKs2+eZiZf2EiwLIXAQPpB+18qqUkyEN2x3G
 c0quS6raAespdMGKzKw2kgeSWJhQlXvDRJXZgvxQoFKqeUpZ/XIzJhO+KfCUUwLsGaof
 E6tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090858; x=1797695658;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Alb6zlQ4pdlvqLNX8quxUEbOljbvVWWLhnI5by9RGLs=;
 b=ZOmuV6ezz63zwAoKdriQzMV/+2+UdzSj1+sWXdM2fTGlUUaVqA8Bo6oi7jGQdPOTor
 MDvLIbcR0boalX0eyZxmJDjsYu4E4RSt3Gqkp01h9E5Uczdcy0HtbZW/b/9IZhUoS2p+
 tLDbCmni6E9HXFPbUUf2zuiZQ60y5QE6Wx/042fkhkiN4rYTYBPbzCEK5/w8nhPV2cH3
 1YUPeRBIPGf3lD8L7Jm0u8lNTpOh9ueaZbeY9eC0MQ9MPOHNAZykMrtGElqlajA/weSM
 xETmPLJc5E03ArcVOH3Z2IlAg1C9rJSPGslEDgySyQAI6vo14SiLbaGSVebbuuG6tdEV
 vP1g==
X-Gm-Message-State: AB4q+uHgBhVnL+RMR9gLbLcZVEENOyL9gEV2Ki5E7undojCHVCXYnrF4
 pAYM5NiLRU+xne2/IkHSg1+Fa+wWXV7Mc0P5D1sBplovQPllrc78etKcE1SmLA==
X-Gm-Gg: AZFdTZdegMOyzUQxgPf6GECK/+ltCOxncfuIdLNOj7wbZ6ThbQqHRYF4Yi1lyCVq95J
 3QMyV5PKat818q2AQS0l8dDyaHg01ehhkm9U+w7kmUHjxHiPPtEF0uLzKfXblSj+X7BWoEyU/15
 SSvoKfeSQ8o2RmHsT90Fkt3HNo2Z5eGUEQQq+wEOYhryuH/7P7x0+dlP1+IGdDQi366V7HuyKKe
 hS7d8UnzY7FqCmW0RLBRW9GqJTWe70huV8jJZfZsycKG7Ltr1o+CiJWU7Edc28fy7bcIHfZYMj/
 tYzKZqvbr0Yxa/LDVY38u+Sk3/EVPTK6OOudoiyEWB2/OQZrKXaDzqPAnCsCq3RNWWvDqsz0n+9
 HC+LFm3UqdZ+opOTpT072Wp+lTwelby4XIviDNTH7bju8/TWLNRxZCyovYLyyDlEDi10Cwky82O
 BCro6Js6S7Hgvw4zmhtjUJw/j9yh0ooHzqmNHvyURcvcp3f3aoq3riOZtCcPiHqG8FcyijijW0I
 epMPpphOwG+QiyPDZ9Y11pZW1umtpJB8fTdgzIiObdTT+klSgSLb0HTyq9YfwJAbCW5alG/K4qE
 dwwlkL2mdWOGUHhlGpYbdW4xpVRCiD6cEhEUEnhdNMgWrEiTGtRzt97w6noHaOen2TJaDrsS5e2
 SK87TUCoV1kpTDecowPUTCA1AQw==
X-Received: by 2002:a05:6000:25c2:b0:4ac:5eed:1d62 with SMTP id
 ffacd0b85a97d-4e55824024cmr2348706f8f.10.1797090858211; 
 Sat, 12 Dec 2026 07:54:18 -0800 (PST)
Received: from ehlo.thunderbird.net
 (p200300faaf37c000b5897a955b016b4b.dip0.t-ipconnect.de.
 [2003:fa:af37:c000:b589:7a95:5b01:6b4b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cad9sm12038079f8f.38.2026.12.12.07.54.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 12 Dec 2026 07:54:17 -0800 (PST)
Date: Sat, 12 Dec 2026 15:54:16 +0000
From: Bernhard Beschow <shentey@gmail.com>
To: qemu-devel@nongnu.org, Tommaso Califano <tcalifano@redhat.com>
CC: Markus Armbruster <armbru@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Junjie Cao <junjie.cao@linux.dev>,
 =?ISO-8859-1?Q?Marc-Andr=E9_Lureau?= <marcandre.lureau@redhat.com>,
 qemu-stable@nongnu.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_4/9=5D_hw/usb/dev-mtp=3A_Handl?=
 =?US-ASCII?Q?e_invalid_characters_in_utf16=5Fto=5Fstr=28=29?=
In-Reply-To: <20261112174907.158825-5-tcalifano@redhat.com>
References: <20261112174907.158825-1-tcalifano@redhat.com>
 <20261112174907.158825-5-tcalifano@redhat.com>
Message-ID: <7EBA2C14-1763-4E12-9232-0CE8A9BB9915@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=shentey@gmail.com; helo=mail-wr1-x434.google.com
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Am 12=2E November 2026 17:49:01 UTC schrieb Tommaso Califano <tcalifano@re=
dhat=2Ecom>:
>wcstombs(NULL, wstr, 0) returns (size_t)-1 when the string contains a
>character that cannot be converted=2E The return value was not checked, s=
o
>dlen + 1 wrapped to 0, g_malloc(0) returned NULL, and
>usb_mtp_write_metadata() dereferenced it in strchr()=2E
>
>Use size_t, return NULL on conversion failure, and reject the
>filename in usb_mtp_write_metadata() when that happens=2E
>
>Cc: qemu-stable@nongnu=2Eorg
>Fixes: 6de02a13232a ("usb-mtp: fix utf16_to_str")
>Resolves: https://gitlab=2Ecom/qemu-project/qemu/-/work_items/4529
>Suggested-by: Hui Peng <https://gitlab=2Ecom/benquike>
>Signed-off-by: Tommaso Califano <tcalifano@redhat=2Ecom>
>---
> hw/usb/dev-mtp=2Ec | 15 ++++++++++-----
> 1 file changed, 10 insertions(+), 5 deletions(-)
>
>diff --git a/hw/usb/dev-mtp=2Ec b/hw/usb/dev-mtp=2Ec
>index 1a26f681ce=2E=2E7233470558 100644
>--- a/hw/usb/dev-mtp=2Ec
>+++ b/hw/usb/dev-mtp=2Ec
>@@ -1563,7 +1563,8 @@ static void usb_mtp_cancel_packet(USBDevice *dev, U=
SBPacket *p)
> static char *utf16_to_str(uint8_t len, uint8_t *str16)

Rather than implementing this function ourselves, can ww drop it entirely =
and use g_utf16_to_utf8() directly instead?

Best regards,
Bernhard

> {
>     wchar_t *wstr =3D g_new0(wchar_t, len + 1);
>-    int count, dlen;
>+    int count;
>+    size_t dlen;
>     char *dest;
>=20
>     for (count =3D 0; count < len; count++) {
>@@ -1572,9 +1573,13 @@ static char *utf16_to_str(uint8_t len, uint8_t *st=
r16)
>     }
>     wstr[count] =3D 0;
>=20
>-    dlen =3D wcstombs(NULL, wstr, 0) + 1;
>-    dest =3D g_malloc(dlen);
>-    wcstombs(dest, wstr, dlen);
>+    dlen =3D wcstombs(NULL, wstr, 0);
>+    if (dlen =3D=3D (size_t)-1) {
>+        g_free(wstr);
>+        return NULL;
>+    }
>+    dest =3D g_malloc(dlen + 1);
>+    wcstombs(dest, wstr, dlen + 1);
>     g_free(wstr);
>     return dest;
> }
>@@ -1739,7 +1744,7 @@ static void usb_mtp_write_metadata(MTPState *s)
>     filename =3D utf16_to_str(MIN(dataset->length, filename_chars),
>                             dataset->filename);
>=20
>-    if (strchr(filename, '/')) {
>+    if (!filename || strchr(filename, '/')) {
>         usb_mtp_queue_result(s, RES_PARAMETER_NOT_SUPPORTED, d->trans,
>                              0, 0, 0, 0);
>         g_free(filename);

