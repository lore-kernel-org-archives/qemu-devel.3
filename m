Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61779606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENOQLeXr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYNcM-00063I-O7; Tue, 01 Dec 2026 08:09:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNcL-00062w-Pc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:09:57 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNcK-0003LQ-Am
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 08:09:57 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso10798544d50.3
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 05:09:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130594; cv=none;
 d=google.com; s=arc-20260327;
 b=otcJXxscGIPfgWv5hdqwdGQwNhP07CFZ9K/Zkwb53wPN4ZdXkXlhCdH/+m7biYAiz1
 g57ugMwVczWwdxvBHxU2LqHcQrkuSjgTviPQpSJ6BtJYz+JcImJpmfpUx6pjWmEIRgk0
 lIcKdPBeVwnOKbZ0IjqLZQVEf4YymB6dy71WzAoLyNmDOgBgRW43q2v0DTOUyzKqOm+9
 JaUTSLXoXLYZZPxFsF6JvhIjl8RYcl8aRM+HNkJ+TxHVBvEY7nqWCfJ3k8Ua8MdDZ612
 gfldo2Ff6SG9S3LilbMvm65w1ol2H+usNwrE4+/h6y+SM0D2a60k3tq8LMuWCbB/0/Fs
 yzwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yFOZp6BSmKejZEtcrPjr+ltXBofDRDVQv467OqcVAuc=;
 fh=q217hdQA5EougQ2QQeQqaZMYsRSDdYyGrzoz06BtFGk=;
 b=K+gGtAtOGiSrNk2TWrPsH556Unv6WqAnqyG9cmDbSGl5YKaYgfXVqVbsodoZFgTPBS
 +929/O8F8cyO2i9ZcPlR2yqALifU2FdD1ZNtodrY/PpwL2qnfRGxdZr+LW+cwQZKbRF1
 K6noh8Rn3zp1pyEOXvZQc/YW+KMH676r6cprtC2avJq+bBr+z+6/E1P6T6EyzD4+pwFD
 ryqYEXSSB/aY7re3aA9Rt0f72JqsRwWRKdvs3vIi5DKgS9rE7ftyUxytLxGNbMv8OSZc
 M1dpSWYGbBl5L9xSvpUG6/CW1VO3DRUprH29LriSKwq3X1pyNaRCVOeGKKEtkQi/z1Yb
 0pGw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130594; x=1796735394; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yFOZp6BSmKejZEtcrPjr+ltXBofDRDVQv467OqcVAuc=;
 b=ENOQLeXrEH18pYU1BbiGoi3Llrk6B6GtmkOyApZoBhG3od6INRsYit2crwNhL0TM1e
 MRvM4Zmdr5X/ITnl1StilYa4eV9A60f/0hrNma/nqyr/50JSZBAuAlw3qz9G60mIkILc
 XgW347Y8R4bfP9M434FFAXMquZ9mCvVR9v94P92ZjwmZz6+2ioMOfPoEvq7hntrutYrv
 zgtwMgD8pstZvsvlqOyGYwE0Lxq7Gd8B1TE7DldG63AFqC43QsvJKrLPhvhCLo3NFZy+
 Z2388v2KcGowu1yhGkE6ikiAtt31Oguyso/J86VxnE71TSR+/MOM8pANfM7J71XWBbTD
 jVBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130594; x=1796735394;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yFOZp6BSmKejZEtcrPjr+ltXBofDRDVQv467OqcVAuc=;
 b=xjAJmX0ma+480mALTjRVE/Zv6l6fM6U1HmiHQijYC2UsDOgCUPKob0Yqj+/GCfHZ+s
 2WjpHc3e64wUV9661OUR4b+PbasHV0kPROtxHm/hkHbdk1nzOLBgZtwnFW8vL0QrMFw+
 LPrUNzgBIMpg88RdyFozFE5cXCE2AXfbsTC7TGOsAUYiB1QpCxGZXsrZzzq5H5lWHIu6
 gAWJ5nokL86PEepAYSiw4Xbi9f+hWsHqgcBv0jjaIt0UPaNABLcMidbtmCko9rOlp8dj
 s3uy+H9QIjiexUenqFG83r8/DHzYQEx4xpMxKzMPGWeyXa3RBtbziH+aYSHYoXhKnj2B
 EL3A==
X-Gm-Message-State: APuU4Z9yZ+xDDThhcEZH+657pEapGvlpQK1zZVEUqwM/7twgrH5enezF
 t66glFvQ84cTx3s4wsZnjFj2NY8nnEtQaCQbkIQZgBsB57sA4J115o+AXA2vMbAiwBLEML/YOK/
 oNNAuTzvpQ14yEH8Cqu82PHwMCy2JRcs=
X-Gm-Gg: AZFdTZdAvindXyAmApjgPfF9K6/NkwyEiX9rTfjN+stpTVTjxVq15jxdJypH9WcIoCP
 kxcdSJxNmsRRiW49o20pU08Isfi1V/tprAyrM6VdfM6gtakcXga/nrLv8rUcePHjKgOf07BS+sC
 gegAhWkEUOVwcPZ2uB5pc/4XEsM3+0oX9vrCgCHvQTkqEu8ck0jc8LcQg9G2ozS0SGyR7z5E3ya
 gG4v7R0iOdXUCCWsMy8WrzIAltDkF9CLgYnTYH3vBQp4Z6/WFFlMbeDL+Wim6xB4EZEW+AF7cFi
 i2UKrNBI+ooC/wRDTVI8VoYmzIRQhNcTmLPZHf0A+DuMy387+sDMB3lzsyl1pWKPs8c6OBe0Rzx
 8RfaCu5c0Rv1jPW+g9UagdWF25/A3zwAGccqWNQS4wmADwcl1xlAO95Frd0Iie6d/rDo=
X-Received: by 2002:a05:690e:47c8:10b0:67c:3a93:628d with SMTP id
 956f58d0204a3-67df442315fmr8293207d50.26.1796130594548; Tue, 01 Dec 2026
 05:09:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
 <20261130-fsi-resettable-v1-2-199ff0ffb3d9@gmail.com>
In-Reply-To: <20261130-fsi-resettable-v1-2-199ff0ffb3d9@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:09:43 +0800
X-Gm-Features: Aa3M54opqh1iFUwH2IkILd-FSNozzV4RXkezeyxL21fthMZ3zKEtCQH7ifTEiAg
Message-ID: <CAEUhbmXGOKCZw=PFN68hPMEYncg3v8DrVrucFWaPoAgfbJn4Kg@mail.gmail.com>
Subject: Re: [PATCH 2/3] hw/fsi/fsi: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Ninad Palsule <ninad@linux.ibm.com>, 
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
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

On Mon, Nov 30, 2026 at 7:29=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> fsi_slave_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/fsi/fsi.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

