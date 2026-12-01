Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9936F606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HNGNYdKx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYMx7-00045I-TG; Tue, 01 Dec 2026 07:27:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMwr-0003vr-1X
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:27:06 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYMwp-0002HX-Li
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 07:27:04 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b5c0d8a835so24425617b3.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 04:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796128023; cv=none;
 d=google.com; s=arc-20260327;
 b=WbPb8w2LEySIVGs3seDEtK36BjFk5DsHh+cW2KZgQlK0Bf40RLZILsiUKDHu3AE1ba
 4SVv6xoK1ccSZNSN5eYjfMJDfxT8Fza26Wrb2CRSGZzOHn0CFljP2PRKcegcaM91ymf6
 oLA3kxDwcP9iiWfSNDKEIAW0YXUzZ4jYMmlylXPPiChnxA9xcYz9YQfMd4LfFNX7IgXd
 dlvC+pHCrtAU63BrgotiqSV/RUHLPuSIuwI1kg5pNR8FJvML8ZOVRfy+Xd+TVG9WWPfv
 ofaGb2E/ysN51Nts2IDO86e+glZjQ7ujzijb/bSOiT4rmbJNK899FPdadAd36f99tUTG
 M4Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NXDArHZh8oLq/KI8pnFGP6+wubivoNn4KXRzbLxffoQ=;
 fh=o10I5MwrgSWx7GvmOxhgPYkkm1Vfic7kS6qM2KgXJko=;
 b=ncwOROR/bwDcH4KrAB50+BUGJgRn1Faw/OUjsNxyNdGl0klKJcbWhy6XiAaFi0+BLS
 U4u7c/1QSAJbbkKMw0e+uHy4b+WyBNBbI/jMUKZLz6iAMy2joIfjRfRiq37PlOWGJsOJ
 lyx5PmAQ3rMvS6/VH66AksrGekvX3W6XGr/WunIyaa8V0+BbqNFdSq6yWB5OLEYsYme6
 4sqt8U8JbOAHLTpfnGJxZSwKyH8JCR9arMF/jPEOYbsci0n2gV6uQpdaW8XYdTSius1D
 fQgh3sasEbhnLFZn96pAmU5wVx3O7/j8ODZOMNptGtSfsZbTfmTaHiZxabLrL/o2hdpI
 csaQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796128023; x=1796732823; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NXDArHZh8oLq/KI8pnFGP6+wubivoNn4KXRzbLxffoQ=;
 b=HNGNYdKxy5NqHl134eksoXuNz51MI7cXDQ68tNQkEWvmnQA3eOSHsJ9XgLXzZM66O6
 /XgVxCMcDqPD5MqmxjG1TtQDJGxFeGmm6lauKyIZ8KBEyN3wQBngHBUD6/+B2cO928dv
 Xinai6VNj/gHyNEt391sdMNElVgzuYfo6lNZ5wN2dEsr8G3TgSZ6xgJQGatDaN2b0vSp
 2w9WeS+XVE/9YcBltBsHpWtkdEjZmsCPtejOvWfgneAqZvfz6l9TSZDNPv2rZxzfq1x3
 x+v6fDJedxMnBDnyjFkF6PmxicmLfPTV6NWRJo35t4u/DWWlOF+lx5SMV6aAQoNl9eL8
 +lXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796128023; x=1796732823;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NXDArHZh8oLq/KI8pnFGP6+wubivoNn4KXRzbLxffoQ=;
 b=JYlMWYFsqHr1RrXAVhvPR7Oo7iSX3plgi0+SfQW+UNd5q3EQ3XOA1eio4cUzmjblJW
 Mzzv4DgAuIp8j3KPJcwvRWgtFwlE5ql+TwpwRWM6hfMwYzxEj4LAKyFgri++rEm3XxpA
 uGeK++LSB5jlqgBjXSjqvpsB0/h8rXg6htbeWxk/e+chCoZrSyK1gv4A+kR8loASdJ9e
 7H0WsfJoLQSks55Aqdd8kUiuKsakAr/xYEmfurR2uFUErJORk8qTGTR5GnDZ9XS9WOUv
 dwnEV5XTMO/8hl8XBKCjMBZpY0de9B9HJbGPlkuUQhVBg1flzoLY3KcNVHzAW2PnApA7
 E02Q==
X-Gm-Message-State: APuU4Z/qURV7yom6PzmeKR8gnoS8K64/49caZcvzDq5FLtSMRP2G670a
 7of4E47w1hvwiyhplF07BPKMfsqIv0DfjKWDNrwxtCLGnETGfiCdD2jwwQPIll5OCuERKQTYtEe
 PrwrhGaMHxpCQY3phKAHH8yFB3F8zXeI=
X-Gm-Gg: AZFdTZfGfORHrTsxqlXnYGEP8F3cJnkqg5/QwiuT3Qb0qD86/0udc8Oy+0/jaUthudF
 +g8vkMA9UBr4PL9Nu4eFPhvCpdFXQ9ow6acM5ApEGDB6UDkDN6mTzig/tV3ayapttBFo2uqvYTc
 BWVa0pPDZS5KTgk1+gILyyYDaKwP9/qwGr6R3GQi9YQZxP6UsJkPp+RT5Ma/AIhAu7Vb2IQ9Y/o
 TDeRFGyGZIQxJ4h4BQ0EQFGZ1tQNNlUvbHfhKPWQ2KGYfzXih4RtpS28Vxs3UivJ4HhCgC22IvE
 IjfblXUbRwurp80mLB3mn4/wRWdTOGn8ULcqtz/6ViCiH0F+xn3lTTNOs3NU//WT4/jevyZhgt4
 t+BYV1WIvjtGJ9f2X/1rsXBhcPYPJ0LBTFi8F4NOvsxLg5oKDn0+UviL3qOnC01naX8Ir/Zc=
X-Received: by 2002:a05:690e:1385:b0:67c:2674:ec72 with SMTP id
 956f58d0204a3-67df42b4b16mr19555352d50.4.1796128022604; Tue, 01 Dec 2026
 04:27:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-ppc-resettable-v1-0-dc9f7fe881e4@gmail.com>
 <20261130-ppc-resettable-v1-8-dc9f7fe881e4@gmail.com>
In-Reply-To: <20261130-ppc-resettable-v1-8-dc9f7fe881e4@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:26:52 +0800
X-Gm-Features: Aa3M54pUo7lVhMJX0H2lA6DzTa_fLBwXIVQQCfPv2IpbxeweTVLBsBXVftA0mmg
Message-ID: <CAEUhbmWaGuwi1_XzR=oxwsE_m25cpSYkRn4x-7M9vPaXo_K8hw@mail.gmail.com>
Subject: Re: [PATCH 8/8] hw/ppc/spapr_vio: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Nicholas Piggin <npiggin@gmail.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, Amit Machhiwal <amachhiw@linux.ibm.com>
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

On Mon, Nov 30, 2026 at 2:11=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> three-phase ResettableClass interface by setting phases.hold directly,
> as TYPE_DEVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/ppc/spapr_vio.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

