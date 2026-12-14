Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BDF606A31D
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=aucegypt.edu header.i=@aucegypt.edu header.a=rsa-sha256 header.s=google header.b=H4ywqPyi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdCAP-00081s-30; Mon, 14 Dec 2026 14:57:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <abdallahfathi@aucegypt.edu>)
 id 1xdB4Q-0001ot-OS
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 13:46:49 -0500
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <abdallahfathi@aucegypt.edu>)
 id 1xdB4I-0004kU-6v
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 13:46:43 -0500
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5be4fea434bso334384e87.1
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 10:46:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273992; cv=none;
 d=google.com; s=arc-20260327;
 b=lJJ07EfmE9T4q8poJNS00elgiiJEN07KbfJ1BFGCyXlhn0wDtctw642Ec7Q1QhKAXM
 r0a+CS+y4UMss99zGgwc0o3LjN0rQIpDfJ62ppZ2Y3+t6zqMu/GbY9vwZ2a40SjloWW+
 xoWiH7VWhLsaLcV7eLbjGB9yyYQ5eJdq1MR3oBMjdxCEuBJpMxKVbFCR2+rTd5dlwMZ3
 r9seUfcNDFsSxQnisnivFcgCHmeU16IVvwRaFPBpDkoWyzwjuC+jFDtEaDCLEzK2tj4E
 lVZTOqx9EZa75cQ2ygxbmKyTBOHmkjgJ7bVPOtJ7QyAznA39u+JZ0v0g8w+fZbGTSvzi
 AUsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=RZk/JKvTDC60Nw4hbEEEDwv4EkLvnhZ1/0UIyRlKXP8=;
 fh=7o2qN5ny60AgQiuqM3w0pHwc1OJhwwMMmqFWCh+JmL4=;
 b=ZCXMYrTynbmC8O2+/hJfg9Cng6pvneBhYBwbaDGmkftdUhVfpaFmwDbPtC3oKesatL
 ZZJ87yOePxlNrGcLnBX5AtAqhOdrG/UWiP2rlIzWvJSu/2LiDSxEP7N7BdRSQndGCO4E
 gv1I3Vha9LLWAwy6aMGM8PRTdUG27JpaWOjpj/NAQsRcm/CMCN9d7hHKnfSV1gtZXsDt
 1FEMM4gsC+FfPNhzCU9gNJxmcPYHUyblJrA9dCOGEKz+WNLMcElnle3t9uJv8FjEpjhq
 dMTlIFCtIKUVau2hvYuHWk+UK1rgea7M8zug5cAYnPwOIK7EYlCnYDq2n3qAaGrnqmiz
 PNhA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=aucegypt.edu; s=google; t=1797273992; x=1797878792; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RZk/JKvTDC60Nw4hbEEEDwv4EkLvnhZ1/0UIyRlKXP8=;
 b=H4ywqPyinS4vjlTJHw6nwKOeu7e676cDpEvnsdeyJkYYi7Z4N36yUukMJXini+daH3
 BO670ZSOe3VwJ9PflqoYTJ0FdAHnD35xWH4xabOX3b96DhqJucp8iWUN1ZIE1s47fp6p
 NFXtOwOYuePJV2Srp9tvKtYtyQv9m6lAEnXGk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273992; x=1797878792;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=RZk/JKvTDC60Nw4hbEEEDwv4EkLvnhZ1/0UIyRlKXP8=;
 b=BMBK+mg9clXZeZY1JzQ2256NH6hlcGlS9Meo4Wwqihmg/mRMqKSWolU1h1Dn7mvoh/
 /Ngz2UvaCZxcA8iAlNtBuOVdT7J2BI5PXwwd7JjYUefrZVreQiVzSA/r8HT9y+f+qTTM
 BU010M+snU5b8agmCfMP0e8lI/g+Uald1yylFW8rfGctGmH0bgRzniLu819LkKga9MXf
 PUMqnKo8wdjPtngQdyNgfydssFo91MdLm4lBLZSVJ2OrBsneEjjPzWbSxpWsR5BWxd5d
 uszJHKQ0wlVDMN0aqflMxhECWLeDum53rbQI7WZmmHnDbW2qXwt7FU2/PoUV+VYdmCwj
 p0DQ==
X-Gm-Message-State: AB4q+uEu2rJaQbDU5Qsg44/FiFDGbGomQsj/3R8o8MDMjzi2lBMoYXNx
 CR6/5dV1Jgfb5+ZsQYeU5SiA3GR8ekvl3bMlYEL9xGXYASY+fiUiUHfJSisV1cxjZsmPRBlSSkQ
 ela29ccDzhCiGmQNysCjR/VoX0XRwfZPcUOrevy38EfYKF/JiWZVZqYWnlVjFbJ2ienWD6GtabU
 21tkHZF3o//tl726MPODXf
X-Gm-Gg: AZFdTZf0Sbsc5xGNN4ZEBu2tSsHItNBxu5MTRULpm6MZB7asmtaQXU4J3sm2N0OVYPA
 hjQpzB+lPesfgLQp7BfQ/V7kPLdYC5WXLZAIj1sIw7gP8K8e+/JS8RVQjZwH3PbzPlSb+e31GEB
 imgqLK9wyq+JRar5O21bj4RjgxKYlPtVkDebFUm9ok4YRXF8IXX6q8QcmRnngNA6G3frccC9jfA
 XQsWYzDhSTsEZomiEknoA1EK/h4EJAsTF1DQMvHhBXULttFnObVglc0JbSPapDO0UepliqJzprH
 hBSqZ0cIjxeWBNrYEFRAvw31CaIWZiEV4ign51ZMglIFrEs6m+Ih3ysutgNh0aaDgG60r+7eCO/
 j5J/e8CJAaizWw59vnkyrp6FkmWoPuQSNH/qf2JFB2euqHJ13tI7PRdZLiOyAcDnlkxQUzvzY22
 C7gRK05e0gvtfJotBfWk7Q1MU6sismrhKZSzri144lTEGJdndXRjvzN3ak6oIONk6TSWW86krIf
 dI=
X-Received: by 2002:a05:6512:3355:b0:5c3:a2dc:1728 with SMTP id
 2adb3069b0e04-5c53b8b1888mr255818e87.17.1797273992283; Mon, 14 Dec 2026
 10:46:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Abdallah Mohamed Fathi Saber Afifi <abdallahfathi@aucegypt.edu>
Date: Mon, 14 Dec 2026 20:46:19 +0200
X-Gm-Features: Aa3M54rGBV3N5fZXEM6jFDqD3wP-1yWYZwnBE2miDONtApqB2vhgUAwS90JGQBI
Message-ID: <CAKBg-E3ygKb0MjcN7zj69Lrvpf9jH01rF23PKwbdfPxXz5ZhvQ@mail.gmail.com>
Subject: stable-10.0: please pick 88b73373110b + 63b2c8de7139 (SVE2
 UQXTNB/UQXTNT wrong for 64-bit inputs >= 2^63)
To: qemu-stable@nongnu.org
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, mjt@tls.msk.ru, 
 richard.henderson@linaro.org, peter.maydell@linaro.org
Content-Type: multipart/alternative; boundary="000000000000dfdd9d06629c7598"
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=abdallahfathi@aucegypt.edu; helo=mail-lf1-x129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:56:50 -0500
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000dfdd9d06629c7598
Content-Type: text/plain; charset="UTF-8"

Hello,

Could 63b2c8de7139 ("target/arm: Use do_[us]sat_[bhs] in sve_helper.c") be
considered for stable-10.0, together with the patch before it, 88b73373110b
("target/arm: Introduce do_[us]sat_[bhs] macros")? 63b2c8de7139 uses the
macros that 88b73373110b adds.

Besides the clean-up, 63b2c8de7139 also fixes a wrong-result bug whose code
is
still in 10.0.16. In 10.0.x, the out-of-line helpers for SVE2 UQXTNB and
UQXTNT
on 64-bit source elements use

    #define DO_UQXTN_D(n)  do_sat_bhs(n, 0, UINT32_MAX)

do_sat_bhs() takes int64_t, so a uint64_t input >= 2^63 becomes negative and
saturates to 0 instead of 0xffffffff. The inline expansion (gen_uqxtnb_vec,
unsigned umin) is correct, so the bug only shows when TCG calls the helper.
On
my arm64 host that happens above 512 bits, so the instructions are wrong at
1024 and 2048 bits and right at 128 to 512. 10.1.0 and later are correct.

I found this through Highway's demote_test (DemoteTo u64 -> u32/u16 on its
SVE2
target). With Debian trixie's qemu-user 1:10.0.13+ds-0+deb13u1, it fails at
1024 and 2048 bits; with 11.1.4 it passes. With 10.0.13 at 1024 bits, UQXTNB
and UQXTNT of 0x8000000000000000 and 0xffffffffffffffff both give
0x00000000,
where they should give 0xffffffff. 0x7fffffffffffffff is correct.
target/arm/tcg/sve_helper.c is byte-identical in v10.0.13 and v10.0.16, so
10.0.16 should behave the same. I haven't run 10.0.16 itself.

On v10.0.16, the two commits apply cleanly in order; only the line offsets
change. I haven't built or tested the result.

Thanks,
Abdallah Afifi

--000000000000dfdd9d06629c7598
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><br>Could 63b2c8de7139 (&quot;target/arm: Use do=
_[us]sat_[bhs] in sve_helper.c&quot;) be<br>considered for stable-10.0, tog=
ether with the patch before it, 88b73373110b<br>(&quot;target/arm: Introduc=
e do_[us]sat_[bhs] macros&quot;)? 63b2c8de7139 uses the<br>macros that 88b7=
3373110b adds.<br><br>Besides the clean-up, 63b2c8de7139 also fixes a wrong=
-result bug whose code is<br>still in 10.0.16. In 10.0.x, the out-of-line h=
elpers for SVE2 UQXTNB and UQXTNT<br>on 64-bit source elements use<br><br>=
=C2=A0 =C2=A0 #define DO_UQXTN_D(n) =C2=A0do_sat_bhs(n, 0, UINT32_MAX)<br><=
br>do_sat_bhs() takes int64_t, so a uint64_t input &gt;=3D 2^63 becomes neg=
ative and<br>saturates to 0 instead of 0xffffffff. The inline expansion (ge=
n_uqxtnb_vec,<br>unsigned umin) is correct, so the bug only shows when TCG =
calls the helper. On<br>my arm64 host that happens above 512 bits, so the i=
nstructions are wrong at<br>1024 and 2048 bits and right at 128 to 512. 10.=
1.0 and later are correct.<br><br>I found this through Highway&#39;s demote=
_test (DemoteTo u64 -&gt; u32/u16 on its SVE2<br>target). With Debian trixi=
e&#39;s qemu-user 1:10.0.13+ds-0+deb13u1, it fails at<br>1024 and 2048 bits=
; with 11.1.4 it passes. With 10.0.13 at 1024 bits, UQXTNB<br>and UQXTNT of=
 0x8000000000000000 and 0xffffffffffffffff both give 0x00000000,<br>where t=
hey should give 0xffffffff. 0x7fffffffffffffff is correct.<br>target/arm/tc=
g/sve_helper.c is byte-identical in v10.0.13 and v10.0.16, so<br>10.0.16 sh=
ould behave the same. I haven&#39;t run 10.0.16 itself.<br><br>On v10.0.16,=
 the two commits apply cleanly in order; only the line offsets<br>change. I=
 haven&#39;t built or tested the result.<br><br>Thanks,<br>Abdallah Afifi<b=
r></div>

--000000000000dfdd9d06629c7598--

