Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A6D606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mR9R2u1w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNlL-00024y-7N; Tue, 01 Dec 2026 08:19:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNlJ-00023z-KE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:19:13 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNlI-0006nl-50
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:19:13 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67db0791748so13365184d50.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:19:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796131151; cv=none;
 d=google.com; s=arc-20260327;
 b=cAQj1U51hu6k8DuEpZtTDUNUEXutdtDtnaR4uiF8kqiqj3i3il1nCnJGVBsztBl4cF
 3K4mIjj0Nk8dipSLTPDLRBiX046s5SCnnN3LXwVZgICnHqUTistaOZ4Orl3vvT887N20
 mQOKehg6DqICkjuWvdXAu7mSR2GTFtRmeJsHXvK6xWtH+alOHByyFoDF/w9ad17e18p1
 DeBUvw13qSBHj/6yAlop8mfj/Qzbi9val8Ukc6DkjQsJtaUWbWD4tMxKJ+ifpJc9R91L
 CK78FVSekC6QLwuUiRA8jcv7OsvsJCpAvDN+4cEH/lByMYxLx2PB16f9bHZpQF0UuU6N
 ZRqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=oiGNcZ/mtY4Jxjkq5ShGLlYYHNVPBoyEwXZEqqwFtZg=;
 fh=qyjEIwGxgtGetAjpjGX0y4fiwG6HAWL4ODmoQzRpYzw=;
 b=sfOFKQDusZr6qhF1DOQh/8+KRgqspXBKVwz/V/tATGsLx7byCDSrbrRVw/3APgmKyR
 RrJ3NoGzZS34UgeEVaQGAqYEt9e/ONoO/jNAnP2Bjk5gxfW6BiPK5AhD+gG3WUmaSK5T
 cBf+BQJKIlUB/qiJgV5dbWVHwlxkGC1SuzXdFnCUw1LzHDKhH7W8a40KYw4PoHAWtDBn
 7l//P1usW6tP7yeKLduyNGoNpCa+NaIvxy82gFYMpNO7cWjUQ56G4MQ7Zk3ydgR6VTWY
 md6buJycHuU75OCzMWxuUMK6Je04FAkPOyvm8KAvIXpqbTSwFcGeZw0oT4s9bEf3iW/b
 2+Gg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796131151; x=1796735951; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oiGNcZ/mtY4Jxjkq5ShGLlYYHNVPBoyEwXZEqqwFtZg=;
 b=mR9R2u1wc1Xl0g6157XZq5HwvmpOS/QypViH5uG34f/DG9I6ccB0GyEjNm5VTzxkaY
 cCmd/wmXi5mnY4zbO7vqomE35rolPI0wb7CpH2XxXbtF92fx6IEDFGKwxZsd/Icb/EDQ
 Q2ZOLUeExfGAWdRbjBji+QgVdu7SeNTZumEMnd0RUFVmRHFr8X+92BWwfReJsUFOBPEA
 izAU9giMm0+qCbVMucRtZK1AwRh8yF6BYwr2xfYMMNmR7o1YoXFDWH3gl7eZftXmC+z+
 /Q5qNbEXtaMOys7adi2SdHecRSnPSx+u5CpSEo4x7IgwIsu7L9VTmDmEg5/rUnCSyL2S
 TlZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131151; x=1796735951;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oiGNcZ/mtY4Jxjkq5ShGLlYYHNVPBoyEwXZEqqwFtZg=;
 b=hkn8e2yvV66ZBkvnhGKDZAQj06hJOLRwgMA8vsn8eJL+FuzbEljf0TTXiixEcnjMEh
 H2uPzmjo+KYEv5+VIwSbwz2nD8++oI8qViTnpDlrsjJ3Syk94/mLeLSRWg94kI6fI5qU
 hmpwHjgF0NOFD8NqxlyfAFsAZvW9Z4Nk1Zm8edeD6Ri0oe6fR5ID47EmUePTzBzY+qtt
 U5m3H+SL4LE9TiJdxNklnNYHyoyjERwP2s1wwllSJBL9idpvIMYmf6i13Mbym5hlW/cG
 3mJj8czstlas5KTQUto/cbNm+jogHkudsYqojsFfPACDBsJd1inPnoJkD3CH3wLyIxGc
 fC0A==
X-Gm-Message-State: APuU4Z8FA1E+IJYcacOSCS8ox6Ma+dxL7hbzlj7jlX5+Kl+IdC7tenTP
 +dQ9Git+/dFy1KFf5uiGZk+p0IrrGQAcis60v7kYeqZqP8rcE32wdbqa5HR/WWbScukhx3orLjt
 V3qGrUni+mXYLtxjp6PTxz/yg9k0KhKU=
X-Gm-Gg: AZFdTZdC8lVqPL41MvfoiTvtcJRzyCsPFfsocr+ZCnNS5s5vzkVoctPpiI+XBXbTYb9
 FCDfWfAuAZzhXAslZHP0yFEFko356RCpSq4DJDSgld37bChrwF1VOVZUrWH0HcOHLIQ6TKwbOzD
 xAuTQyaZWlogqML+yYjeVhd6Hwnqo4/tglyUycp9TtGNUCqgkRPbVxyCFm4NqRfwcjo9eHIkL0M
 dfA5DIBL60Ork4HLG15MxoJZSo6ZTsavecuOahkGW89d3UuIamkVs6OHSkqu7F7aNVt3QZ809iD
 GOAWMXqTcDahN9tpUAMeORZAm035jA+tdk2uT/nLfR9egQh6i28A94T4TTEof24FNE3JB93EDU3
 sSf3T0XZns5IkV5Rsx+FjdB0bYkHKQiPiZGuh/Gtdz/4p0nyikMTnOEpy6L1AbxuKefaT
X-Received: by 2002:a05:690e:4807:b0:67d:c255:9c0e with SMTP id
 956f58d0204a3-67df43f8305mr9189761d50.44.1796131150961; Tue, 01 Dec 2026
 05:19:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com>
 <20261130-isa-resettable-v1-2-7ce9b1065b7d@gmail.com>
In-Reply-To: <20261130-isa-resettable-v1-2-7ce9b1065b7d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:18:59 +0800
X-Gm-Features: Aa3M54o6j_xPfS9a97uQGNFAipvkDxFiBXVDpaXB2q3nozVwkuljii9y3B2N_Uw
Message-ID: <CAEUhbmVWqjq1uoL5C0TkfGSrmtLz6Xy28OTuhNyzxqC_vGXXBA@mail.gmail.com>
Subject: Re: [PATCH 2/4] hw/isa/pc87312: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 =?UTF-8?Q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, qemu-ppc@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb129.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 1:21=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> pc87312_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/isa/pc87312.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

