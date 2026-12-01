Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09F6606A329
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMp0Kq4P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHem-0001Ae-FD; Tue, 01 Dec 2026 01:48:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHek-00011J-Mf
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:48:02 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHej-0007pu-7V
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:48:02 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b5c0d8a835so20823197b3.2
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:48:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107680; cv=none;
 d=google.com; s=arc-20260327;
 b=qeM1we/Vp4po8Oqccq0zcgsVDSYWZmHLWDuwIbltrIFRzYhxj11GgshhivVsjDsrGx
 dvu9c0+fY1LlFqVMBl6+K7wKOdXOJuvVWkyioOy7ps0BvH9xvfOd5eEYUomJoWScWhHm
 m3fvhbjkJAp09EPuWMlIIate46bYNR/6T73TN5GwnyXUSVCiwBP6vbyddnP+DeVSPKDM
 rr59VKr7jiyn2uExRO/QcCPnwZ6VPAgx98gz4IuzL5XWNNsU6sSX83ZxF7XCDsSE5uey
 2eolfoJu1UCDP16ukiGOhh19MYmtlFTEkbFyrUgSYvdkHtT18AiBgQcxzWvHXfasCgKQ
 8NgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4XyiKjskXea8gLEdXvmYLhEvcA6IKcmercLIRwiDc7o=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=SvHtUUlMW09c5yJxBqoxFaXWknVeCJ6PKs7A/FaGlwOwR1jET+O5c7BJLlQBr3VFiI
 hqXFHGAyvG884R+YbJC+wwgTeCgr0HHU/DsUbVuBnRlDzX14ebJV9z/rW2IAdzZ6ilk2
 9j2K+gYB2FDWG+jiTZvlUpB3evbJfd09HKvh7C5TxmAYZf3cT5QBcYPxibcEsBdCJCml
 HSQ7J5k66Ewx1n7Pa4DvXkE34KpoCWkkoNvB2xPUFpsXSkG4e3QJAXj3erxqfUYhYFq9
 i1/8o/N8sI1+/oZ6SAERdMNZg3N/c0uu//QAmGt1pYIYO/WWjtMFT1NubqFAR/GCWYJ5
 NOqw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107680; x=1796712480; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4XyiKjskXea8gLEdXvmYLhEvcA6IKcmercLIRwiDc7o=;
 b=QMp0Kq4PXQ2RSWK+VGn+NZf+9sGlDMEidkTtvCHPHExdggzqNjxUF7L8R2wFRvSf61
 p/zR3DSOV6pH730vt2+AEWk2OIJDv4M2fbe5FaJJsIx43n8ODSeVO6mGg9pmOwKvOAvT
 7NVjyMjs9Fuwve0ghosFFx21SMfmRop3+aGs+4dyEy0lV8yT+PNmsfbrIipFgXxTyRxn
 5dRrq7665ijyY5nTHcji6CZ3yk5HPfViuLm5yfxf/FHDq7SJiIFcKKECdSuTkSJw/G6c
 lmLqFHpR0i2MWD2wii0AmR0pt4L8yWm9XfEQSbGqosgiz7e9YQm26j9nmw8s6ic4Aqaj
 VzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107680; x=1796712480;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4XyiKjskXea8gLEdXvmYLhEvcA6IKcmercLIRwiDc7o=;
 b=yKlQQ2blO6Hglrz5dVSDRSqcypYuaiHyEC2Ub2jb/3NU0wUdkNdTEI+vKsb5EziPQ4
 +jxigLTf/rvZMyOS4TesVQYEG6vxwFSJ6jnL41Jgb43pl11h8Dwx5rVJtI+AZB/mrUDc
 16vbmd159xbota5w8ScXqpd39bPT6Wqb5ixBN8agFv0FJw4BE07dorbx6rT2tjrMHXO/
 o3nx70VxqIwKflOkCiHbY3XXOlJfJ/ThXRRYfXznwi1vXsyxW2F5RWQ7FqxfEWJKPYuU
 vEn4fhcMtTbbhUnhQ1mF4hRMI/Rn5Ggj5Ah4hjhogvi7a/inHBnncSPj/Uijiyr2JzCS
 ogJQ==
X-Gm-Message-State: APuU4Z/MhnkJWpsArrtJHQnl/CGjfCkmf6+Inm2eVVNatAT+Q96mAhcd
 0mNHJ7+vGqQOOUxD8JoXMKMIz8LyA0L3SvKHnWPbiZub5SbhuB56Ls0OaXm6FkDbSKwOz7sZ4Lr
 eEtuDiGlI6/zhddgaxu1TdCr9/ngz1+Xt9CNgx7yHEA==
X-Gm-Gg: AZFdTZfXFq2xkzlZcJQQB4LUtIqZ/HAMlPnSK8hWfjYmetlwkAggmCz84e5sgoTI2ur
 aBJtVtl3Ho18tgXAcgSTMq7gHAtXRa/x8ZK/pctvg6EY4xGB6WbWqCDZVauMnptYn1YTdne6cOy
 3+HOvtKnKqJ3bHfrQadFKmAbodhC3x/i2q5FpjqSKR5fgj+3lJamAv4uNDY/Owjyg7T8fldcQ/j
 +XPz8F3v237tmRKJf93tDY/VCtQbl4qlOJO2vHm8QcgORGu15bx8kodrbOM7TisNhaOt/FxJLdg
 TxbNqVUuO9iAwLISaANUiU8ruou3OZ3WEtkgKW8y6RzegwfFjvDHSGxrSMvb1C2leKKPOpUo6Z3
 l0CrFH23WGpdOsuWZfuIzqPMYI4w0nRrCg/aZSMlO0nkeg7CDWL2GG0mkq/NHuToFYBpA8QA=
X-Received: by 2002:a05:690e:479f:10b0:676:7f47:5e19 with SMTP id
 956f58d0204a3-67df4498232mr12535735d50.93.1796107679859; Mon, 30 Nov 2026
 22:47:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-6-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-6-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:47:46 +0800
X-Gm-Features: Aa3M54oSIj82aUCzhslXB_RTFgipnaVRzMq8eEHsD_2qjbe5QZt1cOhUJET1xaw
Message-ID: <CAEUhbmUib1KLnOwKKXT9uDCs6yFy9pUYH_C=wPnJF9iECspj8A@mail.gmail.com>
Subject: Re: [PATCH 6/8] hw/audio/cs4231: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112a.google.com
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
>  hw/audio/cs4231.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

