Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57202606A333
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tanTRnql
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff31-0004Fy-KP; Mon, 21 Dec 2026 10:11:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <shubhamach777@gmail.com>)
 id 1xfYEq-0002gG-LC
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 02:55:21 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <shubhamach777@gmail.com>)
 id 1xfYEo-0007Bf-Nb
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 02:55:20 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-3b0310a1be0so41659981fa.0
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 23:55:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839714; cv=none;
 d=google.com; s=arc-20260327;
 b=RfyPZ+vSBTwyY36pM/b1oyagt5q3BoC2fE5gPbUkXZwgQFrCsPok6O1sw3jEPHOJwv
 gqM4Mb8dEpStrVTRrfu9Hb7YMtlQa3Q9KCNOl26nYfubedNmre2PlE2SoeeAYWa2T/Vf
 nDNNFAx8oiCbg/n6Sf1vS2eAJZxJIgczWb8uUCIANxVBmheS8pWat4DaB2C2/SmSFCb2
 nhok6Qt+QXgiebJHTD+iCcLYSrfy/aqIiTw/pDPkKC7SBv4CkFydoKt8OEDc3sgURMYM
 MBrUxeSAnwuvbn4wX50tYIyPoL2l+uXcrSavt5jRBL/cEThGeERZPTSc69wgJ5Ye4FPR
 dbPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=ehyEJoj0/AcHcs2+MTTThLIrpu8SZGR7UGnL6mVthvo=;
 fh=kaw2L4sHZvDPseqVdaN6Q7uejyTgUs0egLM0FoE7CYs=;
 b=rZtgGJOX6MQXo95u9Zvmsw4qKxkmHqU2YCfsPc9N9JxS1Sc5gg239gfMZzMTaBPtHb
 mHn7TKBUJrAv0dN9quk7ox2FnZlrJgQAWgidWwyg7frLAdOMJA4/wQbCeav9JBJMXzxJ
 U3Ke1q2GrqfiE/RbrGb3U4vBuabBFvJ7SiXFpYFtWALKGlUedgY0gdBY/AxYpNtLQfoA
 qzfbtPy+xXTML3GzYOR0eS41+a4H/l5LkdRtMfGbq7+ayf0MDZOVmKARq1cA/AwT+4B/
 i7+FYqXV7MHTSOA3uDIGFE+J704oaAhH9gktCUVrQQ4TM6UGVG4ODq7UYF6zb3E3hwII
 +t0g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797839714; x=1798444514; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ehyEJoj0/AcHcs2+MTTThLIrpu8SZGR7UGnL6mVthvo=;
 b=tanTRnqlfeKehdc6yFE1zY8LbrbDEPeU/dmVb/e8vFX/HlkF2q+PDEdwa+KZooB5Qm
 lEiOfW6qANTbyxmOTJ7pWS8tecI2qB4SuIYT+p2ePmCGSVgfQszsELRIvSSP6O8zEbd7
 vTgrhewix79cVxNliPUlJYITTlUXhWRPY7nJQb1vIR0tJeba63Sto9CLCieEzjVhXbdC
 RRT3vdoaoxv5IFVq+fQuu0FGw3KL3jqtpA5aICriq7O6GBad9uriRXN1fi1w+hKprHbA
 Cmt1Qeo3J0yp7PGHTprry/dAMtZ387PpWgtiqO3csylWrln1o4IgmSS4TmuunF/riKnT
 ytrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797839714; x=1798444514;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ehyEJoj0/AcHcs2+MTTThLIrpu8SZGR7UGnL6mVthvo=;
 b=nm2ha2Hluo/D5triXkxEtElYDp6An9/y2dqp6lQmug9QzLvX9fOa6Q5otmC+Idmlj8
 /vkxONYZvUOvt0NUclHv6zDEN5sn1BMGEw+0gsKk6ujzDLZJr70R8/YB69wyppTCTxIQ
 +fxDRBQ5A3jVk5FEX7yTS4xax1uftKSoM9UrUI788Gt5o+pr0PO+4CJ0oPqlmo+H7soU
 +4UsafqOgUq9pVajGvgbSpzJTazaX/qHrypu3YN/5FuXkj6H9jFvfdiQtNkTCX3BITu8
 bF4T9a3kTU9vzY0hzq9s7nbelUSCm2xfjy9Rgu9ioFbIdYDfz+QqaH7sKHDgwEKg2TLo
 Q5WA==
X-Gm-Message-State: AB4q+uGqt31JtxwFYQgh412r2T92g4Dy9D/3OrrWp9pIhPfjnwcdtFYK
 ELJvOD1kPaV7nV0hTnZeygSrDQf8zX/KhNYiDFbXPcZKbzjyL8EK2g3C5O2iOIjnTkiJ3IpICAW
 Vz587p/1lngVsR9V/tYEAJxmAkqpr0WpJgK3lEIM=
X-Gm-Gg: AZFdTZd2+torwAe+Hp3OcPYUHwefHpsA+9LbHKNfHL10A87zEJuwDezIVRpacRbBa5s
 FKv7+AINd/cm/B+qzq85H83BbgeBOViM8AMVZD7IgdxC9eBzjBbWuIeiwK7twCDMGW8QONasILb
 xJ7sdeLPBIneJY7+VuKUdMyKoNA/60VXFYsEB90qwaXC9clQThFPfKnkJOHEwVaMQPAih1HEMr9
 ZRErBGHkgyjZGY7w3T6nWx4iVECm2iRx9pOYTaKsx43Dr7yG23949bRz4nqFKhsOUmqRXn8Ogqc
 S2llBiNLnVBZoPP+M6lf33XbTYxnEIAnQ1B8zltPOvykz05iHnwJUH31u87NVW4VZXeAz194vxK
 bYGefdpoGNZuAtuPK7L+DRM9n7CTvDWM/PX+ZylPWJgYjurx4FaIDjBLaoFudvsOmB/jGUUV+ee
 mY0AI8xguDHUsa83sF
X-Received: by 2002:a2e:ac12:0:b0:3b0:205e:f42e with SMTP id
 38308e7fff4ca-3be72715219mr14941321fa.4.1797839713811; Sun, 20 Dec 2026
 23:55:13 -0800 (PST)
Received: from unknown named unknown by gmailapi.google.com with HTTPREST;
 Mon, 21 Dec 2026 02:55:13 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: M Shubham Achary <shubhamach777@gmail.com>
Date: Mon, 21 Dec 2026 02:55:13 -0500
X-Gm-Features: Aa3M54qmESwoDte0-14OPzZ9qHnzvFLX-Eo5autzNtP1JDyRHtV_MR5ZAiwtzY0
Message-ID: <CAKL1OXx+6OzrR8x7L6whfULT+BPR2zOAyzZt_EG7oFagfo41Mw@mail.gmail.com>
Subject: [Intro] Prospective GSoC 2027 contributor - C/ARM/qtest baseline &
 starter tasks
To: qemu-devel@nongnu.org
Cc: stefanha@redhat.com
Content-Type: multipart/alternative; boundary="0000000000008141c00663202df3"
Received-SPF: pass client-ip=2a00:1450:4864:20::236;
 envelope-from=shubhamach777@gmail.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: 21
X-Spam_score: 2.1
X-Spam_bar: ++
X-Spam_report: (2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URI_FIREBASEAPP=2.996 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:11:32 -0500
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	URI_FIREBASEAPP autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008141c00663202df3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi QEMU team,

I'm M Shubham Achary, a pre-final-year B.Tech CSE (Embedded System Design)
student at Centurion University of Technology and Management, Bhubaneswar,
India (with a prior Diploma in Electronics & Telecommunication). My
background
is primarily in C, Embedded C, Linux, and hardware/simulation bring-up
(including ARM, ESP32, Raspberry Pi 4, and building an RTEMS 7 SPARC
toolchain and running samples on SIS).

I've been preparing ahead of GSoC 2027 using the 2026 ideas list as a
baseline, focusing on C-based device emulation and testing rather than Rust=
.
I've built QEMU locally from source (commit v11.2.0-181-ge3245deb0d on
Linux) and verified the test suites:

- qtest-x86_64: 71 passed, 0 failed, 1 skipped
- qtest-arm: 47 passed, 0 failed, 2 skipped (aspeed-acry-test and
aspeed-sbc-test skipped with 0 subtests executed)

Next, I'm looking for a small C-based BiteSizedTasks issue=E2=80=94ideally =
in
hw/arm/, hw/scsi/, or tests/qtest/=E2=80=94to reproduce locally and submit =
my
first patch. If anyone has a recommended starter task or relevant mailing
list thread to read before the 2027 ideas list is published, I'd appreciate
the pointer.

(For transparency, I am also contributing to RTEMS while preparing for
GSoC 2027.)

GitHub:
https://www.google.com/url?q=3Dhttps://github.com/shubhamachary56821&source=
=3Dgmail&ust=3D1797926113119000&sa=3DE
Notes/Log:
https://www.google.com/url?q=3Dhttps://shubhamcodesincoolway.web.app/blog.h=
tml&source=3Dgmail&ust=3D1797926113119000&sa=3DE

Thanks,
Shubham Achary

--0000000000008141c00663202df3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi QEMU team,<br><br>I&#39;m M Shubham Achary=
, a pre-final-year B.Tech CSE (Embedded System Design)<br>student at Centur=
ion University of Technology and Management, Bhubaneswar,<br>India (with a =
prior Diploma in Electronics &amp; Telecommunication). My background<br>is =
primarily in C, Embedded C, Linux, and hardware/simulation bring-up<br>(inc=
luding ARM, ESP32, Raspberry Pi 4, and building an RTEMS 7 SPARC<br>toolcha=
in and running samples on SIS).<br><br>I&#39;ve been preparing ahead of GSo=
C 2027 using the 2026 ideas list as a<br>baseline, focusing on C-based devi=
ce emulation and testing rather than Rust.<br>I&#39;ve built QEMU locally f=
rom source (commit v11.2.0-181-ge3245deb0d on<br>Linux) and verified the te=
st suites:<br><br>  - qtest-x86_64: 71 passed, 0 failed, 1 skipped<br>  - q=
test-arm:    47 passed, 0 failed, 2 skipped (aspeed-acry-test and<br>      =
            aspeed-sbc-test skipped with 0 subtests executed)<br><br>Next, =
I&#39;m looking for a small C-based BiteSizedTasks issue=E2=80=94ideally in=
<br>hw/arm/, hw/scsi/, or tests/qtest/=E2=80=94to reproduce locally and sub=
mit my<br>first patch. If anyone has a recommended starter task or relevant=
 mailing<br>list thread to read before the 2027 ideas list is published, I&=
#39;d appreciate<br>the pointer.<br><br>(For transparency, I am also contri=
buting to RTEMS while preparing for<br>GSoC 2027.)<br><br>GitHub: <a href=
=3D"https://www.google.com/url?q=3Dhttps://github.com/shubhamachary56821&am=
p;source=3Dgmail&amp;ust=3D1797926113119000&amp;sa=3DE">https://www.google.=
com/url?q=3Dhttps://github.com/shubhamachary56821&amp;source=3Dgmail&amp;us=
t=3D1797926113119000&amp;sa=3DE</a><br>Notes/Log: <a href=3D"https://www.go=
ogle.com/url?q=3Dhttps://shubhamcodesincoolway.web.app/blog.html&amp;source=
=3Dgmail&amp;ust=3D1797926113119000&amp;sa=3DE">https://www.google.com/url?=
q=3Dhttps://shubhamcodesincoolway.web.app/blog.html&amp;source=3Dgmail&amp;=
ust=3D1797926113119000&amp;sa=3DE</a><br><br>Thanks,<br>Shubham Achary</div=
></body></html>

--0000000000008141c00663202df3--

