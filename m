Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13A2606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 06:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klYn2GnW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYHeX-0000Vu-Gl; Tue, 01 Dec 2026 01:47:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHeO-0000No-KZ
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:47:42 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYHeL-0006kJ-T8
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 01:47:38 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67db0791748so12976381d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:47:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796107657; cv=none;
 d=google.com; s=arc-20260327;
 b=a3pwA/lp2qdJb/oPkL3dvcoNgYinYVpfGsWH160rIE1BAFzskFPX/7qy27+kHPDBFJ
 zhVDtzVa4pbp+C5jmW9E8AHdD+jXgtUc+2LvTIDwc8lc7+nensF+LXIV+Jk9P4dWwUcE
 MTobPjhLn2o5EQKfbxtpYg2W5sXKCSoGDwraVUB7zJ/mljoGe1xka1isbVLa9CHNXGyX
 qjaQBx03LYXE5vhWdk9WfmeVwD17vZDpSSavS2JecPm7yVTitxMywGHAaPzxlyx7LAw4
 7ZbfQQnLPI7AvlFtvExOViFuxJtHbJ5brbeJ7Lv4jAnZRjW0rQcECh1ZLA54sPPKHY73
 iI4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hMSXD/T9m/QrGOtQDtEDbVKtaabTfD/A05LQhZl1LT8=;
 fh=qFRJImwOvcUy47w/xZa0bVMPmwnSToieZom3O1I5Dtk=;
 b=ZhnBSO6ZnsnoMm4dGid9VHwGLvqndm+MBU4RdwEdUxI9/7sXlVp1zjR6sq/kO/yjx0
 DGVSn/FiEa4zV0rhHBZIdmEzwnDPFQ0YBHljVHvH4MYPFPBdzNtiRyw0TX55CyjR4QPE
 7pNeaLv4nz+uDvJBuD6OPWw13DGMSYy3Kg3Y82J3snmNmfYMRZ3Qc3jiNJFPJ6P9+N/b
 S3fdM6ULw5POxcZiSe41l8H/VTkxW9hvoDwqPmJspwLC7x/KcVSEhSYX4cY7P4nLM8mx
 n3MLEThFVEZhyodWQwr1amo1IVPTu9Hwl4eX36kVbw7YzJeDW8PmffQtVv/cNTPINbyQ
 2Mew==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796107657; x=1796712457; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hMSXD/T9m/QrGOtQDtEDbVKtaabTfD/A05LQhZl1LT8=;
 b=klYn2GnWPGfxgFsTI4BcY5uArwfYfH9m9S5cb5/PvyZu6FONOXHKl8ZEiqPt2+hlYs
 K9pfui3OSAuZeMGTSxbBgP991k70KxMgyMWihj6TgJhKsWeRy+yyow/0a1J4pMBA/ID0
 2h06SpCovCfgf6Xt6C+7K0bBTsoANXFLNiP/DE+LTMv+6LUg6/MRWkSYWiXvw34HfdGJ
 2GakDTNCjX8OOQEuvGLvBOr9Mdie2PHenLjMvIlgSvbfnHfVmAOqMbXbKuqDX3lvx7XU
 pk3H6zmHhtU35xON5CeIJlXvAiTIM1x6HYgABwOPO/3wteUx2WFVs9rLG4sYfJtb/d2G
 IY3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796107657; x=1796712457;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hMSXD/T9m/QrGOtQDtEDbVKtaabTfD/A05LQhZl1LT8=;
 b=Ti62B0Gq1J7bVWpLITkHp7RCTdVGLNatU5447DlDm9R//gIvyUtRJSqmhP5PF7mUD3
 HuJDJbvQ5+a88VVwVVo8nyBDdmtzogONC0qXhGXOjTR0JnzMliDh12IsbZfTL6S43sqS
 jI55nx6cg3JdMjb4JmYDs6hqaX4LNfoMSVfVj4T3cjVFcstTAFzVd0oM3fRI5DcT8sEO
 FAXXzaCzxGHGjrza/qthh3W2jen4R9VIvGPGbdT1WOMFcy1VsppCYC6wo1DLN1lpztYh
 tscxj4NlDZkJIa+3WbZnoWhFWUr69qoa0XgsI2M5g4lmipx7R35aktmoSvZ1HAknkBf8
 86mg==
X-Gm-Message-State: APuU4Z/Y1xX5og/VacsGsZUQMEYoeet8UXQqmv1oVd1JkgxqEEPJyp1p
 GYs208l/fpmT+mnqffdC3Ej4MKWxysxPbLbbUpNk8Kg7l4J4rhuUfHyig9VkauQR+eKFWXxnnyC
 HhEPKrBptaug2G+FTIPmFTarpfJ+Jvb0=
X-Gm-Gg: AZFdTZdynn8wGkirRxe5SCC4LCSQnqjUulMGxlfwK6cJ28Hdq/hIkA9aM9ordg1t1Oy
 QUwEu1vjMdpFCtmZkesn2KvUO7IfxmWgp1OdL+jEe8uu/nizeiNC0jUoCMKK+43JBCMy1SdcGDH
 tH26ypCpRQkcRevlWR0Zdzzpvv9JFoTetEZW9gx5JTavVgwY4oozOOt+oqOYSyhtj/SLIsB3WkA
 UwYx8/PtFvUFHX3uMV/x1o5ob8/44HIQlWzo9Cx7rWRNLfkEjgJuf+HY3pYwuHO/FCFJ13lU3kp
 e17Ycpj+gHiZLw//F+zg2fNEMjAiIJoLLcgLiOgDvxdJTqKd6ZLNt32V61rCFRc1euQ8XzuMH55
 VrV4o6aMEBLXTTdqgQtpWSk35ltQqg4DKXO+N3Bi3WI06b2fv6ISzB6EET1OgEX3oXQ9kkz8=
X-Received: by 2002:a05:690e:b87:b0:677:c6f6:8cac with SMTP id
 956f58d0204a3-67df40cf6e5mr14766760d50.0.1796107656792; Mon, 30 Nov 2026
 22:47:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-audio-resettable-v1-0-8c05d5953617@gmail.com>
 <20261130-audio-resettable-v1-5-8c05d5953617@gmail.com>
In-Reply-To: <20261130-audio-resettable-v1-5-8c05d5953617@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 14:47:24 +0800
X-Gm-Features: Aa3M54qFvcsPmJJH3nWPpI3rdeyUtjd25ycSMNqdg0vDNFzmEtY-78dNqupbT2w
Message-ID: <CAEUhbmUbS3ADuS+mXiUUm_ih3HOJxwXp57FivSbqVhRqUcBPPA@mail.gmail.com>
Subject: Re: [PATCH 5/8] hw/audio/es1370: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Gerd Hoffmann <kraxel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12b.google.com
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

On Mon, Nov 30, 2026 at 11:48=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_PCI_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/audio/es1370.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

