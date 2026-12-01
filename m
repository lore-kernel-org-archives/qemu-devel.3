Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CCE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s1o5MBA0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYF0f-0003QW-Jc; Mon, 30 Nov 2026 22:58:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYF0d-0003Pj-RO
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:58:27 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYF0c-0001uc-FR
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:58:27 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67c246c0c60so9002357d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:58:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097505; cv=none;
 d=google.com; s=arc-20260327;
 b=LXuZ71MnzcanorMwrToMx8Wkjh1LPJNv8tnQHLpLfX7HKa4Z1LCXG/AeImMNG/M7Jl
 uQffypGUS2ck0Ah375y2Xp3Oov1YnXsfKm0o9syiI7KA5Xee/jE5bbs7AbrGylS5v8rE
 cgevDCrUClu4FvioObXPntdOKVaWxwDUyDIIGfaUuIo/LQ3X8UfoidJy9EuHIrDjoTvY
 dqMBRxlxwu+3i4kWnGGQL0RAcrxE54a/gifMl7pwxU2xhvqSUUpSZNHJaSuotrzqKfvA
 4bGj/omOy/KFtibh31uGHm0/XHLI6wzDFxcNetJyzYJ1C0F15gHac+12CmBpHgPbPk3t
 lE1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2PdE3zcL2oBN0eQqDoZ+pkIPt27AHGhqNtWuAHBkh/s=;
 fh=N48TGPDj4ArISLTKhhrSC6o0OLFzt9WkoAT3eTlC7Uk=;
 b=MU8sIbBiSYIr3aiTUZDzysN9SaKdYFl9axjLFZiisz2xjeV470UoL0E1/PKa2VUzTa
 TVnHXoQUqJduivu1sZVZk366ilxTfVdhHJTTtju/li5/BVtEy7fcmTGJ9xv5lUuV6IQ0
 SoqkPPyKAHWa8IYzkEwONpY6dovB3+JWTZaXy7Cxv9ZpYw/5+5KYn6bvcQRgGP3Fy/AJ
 ZkBQrhONsOl3RTz7CQJvQRz32lTJGNnhh13IjgmBxuvsvoZ8JXSkzs17RzEp/ndTaCHA
 I7YP0SKTMVDEv9g8/Lfu3c48fiuumrvHfchsGm0qTwli/JlvhZ3V694CEN2FfxUrnbL7
 os7w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796097505; x=1796702305; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2PdE3zcL2oBN0eQqDoZ+pkIPt27AHGhqNtWuAHBkh/s=;
 b=s1o5MBA08juY5TrRt+AKAqL0erGouzDr/fN4mi8UVK7rhkULktLKg5BJzAUdIp1xq4
 RiYgxXMyWZXMOEPu/MyGoisMKVzpJtcQgHmmxiUmy+w0Ky5DAg82h78YMAiE1hukhgBQ
 k5ft4p594hdTWpRs8SU/9bfpi/RnD6fVK1TFPm1a8JZZMv77ueMlP/VmKlZJJa8+B7Zt
 GbPEd8U8lhnYfz7f1kmyjTnXwH5SiHq5b1IEEKwMpM5lBlTV2aOMAZlDRVoZK/s7+nJB
 Y9w/1riTjZlewFF8+2eZiVf1RHqvDFq+7yxZyVAP907cehceTEHBscxzeP+Vdm7m3GNQ
 L5yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097505; x=1796702305;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2PdE3zcL2oBN0eQqDoZ+pkIPt27AHGhqNtWuAHBkh/s=;
 b=OHoaKYQdVuRfE1AYvdmoAq2SCPu/qKFAYhIiKLPopiM6CAOpAA7ThxxIf2rNpRfjBy
 Dcwct3li+aPPfQbxnhBi3PmF03Wfeii05AfFGTdU3jjmAYHGMV00Lim/vsjdJhB8AMxc
 7S4FPqCospzpZmQpINGRqEhSi/g9yLlYA+9awljOLSyRKxJ4IDoRUSWtExLf/BNSGPOC
 hAhQUwdgcYsLB3OMFl7BPXTiXSvg02+BHgy56iPvq07y+Cc8gyapy4bu/CmCd0QiNm+N
 DUmg9jRibBpjH7ogU1teLshZntSBadU5/1N2HJKT6JzFYTNvHM6+1sw+lJ7b9KNhw/uv
 L82Q==
X-Gm-Message-State: APuU4Z+HdZRiplEyBan3Z13DubNMiPmMkkJm7YWlBiXYDt8+YOs5AKbk
 TnnHyK7Q9XhrZiH/FQR2KojMQZAFRhhOidmnmzlFmeDwvEKGwygJWbgBlSbnyQQxjRndKGfFKeH
 8DPABb736QrMxI5jOCDeqGIT8mc4XYEA=
X-Gm-Gg: AZFdTZfrM8/NUJIfSvWSxdvF1ZRjQKzwvVU5g5ISzIXKOhm6HFtF+FRAj3kEKhogIAC
 wTfLGPHECFEsiTGKJVab7s5UqOUxbRJh63nuh6D3nOykX+oX/E7awr7+gtzX244/UrOSk5a+A8q
 h7+xxGR6SRlIYDdTQXhT22RCGdqYq96RRLGfH9fzdY/NJY1vTFllM7/8ONThIoPhHQ7530apZ/Q
 /1D7jw+YbEInQYNYYIGmOc0ewL0UEJZ+2CcybzQgfXpsjTYywrEPAlRYqHbQKHvbuTNBg4eTjW0
 4Ie2YmU3VEqPuU3BQ81nJgF2Fp4aeTIg3QxxAZOmsE3nXDVeQbuJ4robSET/cvN+Svwr4ouPv2T
 UT6rqPXuo2zJqYlbdqNW3vZ8lA/Pnpiq+qaEcC4SdfgB84DjuuHQAvwz02B0QQ5x/Nr4=
X-Received: by 2002:a53:b604:0:b0:67d:af5f:44aa with SMTP id
 956f58d0204a3-67df44b0b20mr8731162d50.42.1796097505152; Mon, 30 Nov 2026
 19:58:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com>
In-Reply-To: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:58:14 +0800
X-Gm-Features: Aa3M54od9KCBkgQpwMCSikbV1YzRECutRyoH3EQrzx_5GDUQ_PBSHrnUzv_8V7I
Message-ID: <CAEUhbmW5W9nuPC0U0XK5ZRhPjAO6df9-B9k=F6TY9LG3D2UuzQ@mail.gmail.com>
Subject: Re: [PATCH] hw/i386/xen/xen_platform: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Stefano Stabellini <sstabellini@kernel.org>, 
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>,
 xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb132.google.com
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

On Sun, Nov 29, 2026 at 4:40=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the three-pha=
se ResettableClass interface by setting phases.hold directly, as TYPE_PCI_D=
EVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i386/xen/xen_platform.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

