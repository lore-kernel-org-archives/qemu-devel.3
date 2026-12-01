Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30C3606A320
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IcZy3x8R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHdP-0007r3-MS; Tue, 01 Dec 2026 01:46:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHdH-0007pu-C7
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:46:31 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHdF-0001Xf-T2
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:46:31 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67990a45e02so11788599d50.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:46:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107588; cv=none;
 d=google.com; s=arc-20260327;
 b=OlJaKgDdPevEPVdFUz/7psUMivb7ttTEOBwB442qIOf+lXHm5kyFXt8x+DQhgs7FC9
 biXtVHJU3MYmySR7hhvDFWB/5Beo7Q5NVIACg4izxp5FhT5c5Qq/yNEXUmXFg4zi0jAr
 aG5CqwUeEp3SpAFkCDFnG3NpSEHXxLJZktsVzmQdVkGO+S336Gzel90RAKgFha1KzdNe
 YYOoLdi0wrYks4nkWqo+P6BrygJknODCs6rT+CbSc99T1zCfdatG+A+qFDWtl75D7zsm
 lp27HmPwJ6cbVethgZHufe2/00Q10zq2WIzllKJeyR3b4B88zQ4S81/Z3tJp85XB6/Za
 oD4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6WXv3CNiS5w/+L62qyJWbYyZv8owLs6N07S4G2qTDNY=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=n65WkCu0cVvbGSOhrm6psFH6dG3AA2803bKFsADClLosREsE7iagDRHhLYwdbouvsF
 idNpOTml+ab+XMJmArVY4fNBWaHTe159QLBM2yw+n7Co2mSG5P8VcWBC3sRea72B1yUz
 AQlafmAHd0aGOhuzIsVtTkyAPSp3lS7oD71xDHn9bWPcuy0q5pTbvfCETAei4WPVl0xj
 fo16HjrKCRNqvfLPYoXEf9uNXjsXpS2lWEPoN+HY/kejjn924OxzH32EzVGj809a/76g
 h9Ge8d9EBF1Nj+eebEtYY+npcKm0c/QYKM8vwkmI0OAQqGKkSswI4yd/pgNGBb8mZ/e7
 SRXA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107588; x=1796712388; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6WXv3CNiS5w/+L62qyJWbYyZv8owLs6N07S4G2qTDNY=;
 b=IcZy3x8R0gh8YSaRm4mjItKWOhG9+VV5p0JLZxwaP0F8Rssrmv91M1NPfKXdwyy81x
 bJtWaMejAwmC7GsRB3y2HQPz+dVbvu+qa7zoIGwxOIxZ9MXGmVKWwOeDQQELPZjNdtJi
 B4AXmuRHEuzOGHW2HgAU4/d/lmNNbl8EYFnPU6SHMQwXxssoH0e4MJbdZGYnpZrxbB/A
 8QHQ/MqNX7MhvOlGKA4FRY0N85si5EKVyB86i+7sWW8xCqR9TRgNzlBvMj9Uozw10LGy
 tpiXdXWbe11U+Z/EkIvNxjxXqWkCmFskV6Ja8bM/mka0jcfatfRO2lyvDagMShSSNe8r
 lr2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107588; x=1796712388;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6WXv3CNiS5w/+L62qyJWbYyZv8owLs6N07S4G2qTDNY=;
 b=1MAjA2hqevjiwUQaximX0w2gLibLUpY7Nq9iintHqxbEebVeUD41BnUSTpKlKVPJU8
 eO7bve/WpSdE9COD7Yw4JFGPxDT4KXNAO8Gpk6qI1kMS1MRFvFr7MRK19t7ktBbjx8cY
 nHjWZmb+h+HkYGI+agLNJNAjCQKdDdq3ZPE4xDpKtyrV0+FqniCa4QH9LdK+O9On2TXG
 FQR8iSMAiW+ccHqm2zALg+w0SBMnN+5wp2+DMCwn+9iT0TLt//XFCv8bumnAbDZVMCzo
 rcxUfwgxBneUNq76JZgbjUiHVvx3SB3GLxk3lRAdkzS1+WwRCBFsbIM5YISXPyFuM4Og
 UDpQ==
X-Gm-Message-State: APuU4Z96hdL9Stmb8VWEq3IolkKATJbPywYa+jSOGaoDos59+ig4C+rV
 z5H3jaVj6lmSFM4L09aiLHUwB7VjAZyoiinR3cnuE/5JLrQnyixgwsqWsnjt4J2t+2pb5IXsUi8
 CY0ONuYGRby8lhlSmzwdH93wE1+23Wo03AOrQ11+pQQ==
X-Gm-Gg: AZFdTZft0bmGZehUNzmVixmZEVQGb0I1tjB+W1J8vOWf/zwIeMC1qE4a64mP4memo73
 fmdrz0UaP5qU6gJ8Dypa+i4oISnyT5HOALI0I8CK8HY2WqxAawOJBx3ei1/BA5phwkns04jzbzb
 ykhVzIkdo8BN6lTtWv0BOvFViqgZr8dPORStDcl6QsmvdCK0y484LKuy1nGt4p2FC8U+00aarz4
 1KES9hZ6dhk7ckMtNrn98ttDHPbpixOJ/NctWnUVDoGFfGdH6E1UqlncCfQkuoNapHLGVn7Vzc+
 z53/HQ+dB0/GX8hs0aMZkutqHfIoGe4ZKYSGMJXI1Eh81Xde3ewrf5Ywq2qSFL3rYJzDczfRVxB
 jklJSb5ZdbIF6jpfFHCWimsqIGD2MdDeIb0PDZB6x2foE7rJxGW7/FFdiTkQfSF4jRID0xM4=
X-Received: by 2002:a05:690e:4894:20b0:67d:b54b:3cb8 with SMTP id
 956f58d0204a3-67df43f5c57mr12661278d50.34.1796107588478; Mon, 30 Nov 2026
 22:46:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-2-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-2-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:46:16 +0800
X-Gm-Features: Aa3M54pQpPFHlywwAM2FOf5VDq4LEMjjAEmiyMlcpgIxHNZWgTMcfARxKtdg_8c
Message-ID: <CAEUhbmV_1JYnR73yZJpeEFd+8m94fZcbCcGikVAx6w_bCWB=UA@mail.gmail.com>
Subject: Re: [PATCH 2/8] hw/audio/pl041: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:49=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_SYS_BUS_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/audio/pl041.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

