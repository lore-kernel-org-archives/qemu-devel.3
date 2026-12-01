Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D546606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhWMLnJp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYElC-0001O9-By; Mon, 30 Nov 2026 22:42:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYElA-0001Mx-Bn
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:28 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEl8-0003z8-Tv
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:42:28 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67c58f18765so8900389d50.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:42:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796096542; cv=none;
 d=google.com; s=arc-20260327;
 b=N7MgtdQGWYDcDxerPnFGi7HgCJcqPozBZyoTjZ66s8X9eXArUd7Cih3WM7DMUjurZz
 tpl3xpCyRusAodRq8Czo5G7gNzeRSzqObWTvJG8Vne+dv5lQv2cUEEP9x+AqAFXLhbKD
 gs43+DTm4afcP+NUNCHCaoapHida80xzLE+2d5j8qm8EWYY1xF8TOI+Bgyn5f7xn2nwf
 P6xdBAeQg2KY+xqsfutS6/iE3lDBgZ+LmX07Q43TSnsCknI2rOee7NZ6Dbez/WIFoxkO
 5oaGwPCm/KeFgTQ/VpIFAzS7K0nw1GURPFTXu6Ja2Hyirtv2aPANxUXRhJ+ebX6Tea4d
 K3vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=MyUQr2Ht9QYHxKawJ1EQHwCWsaym0qfY8dwh4v6ZU70=;
 fh=zbvUULH/vb4VacnUi3kTBywYTMLEv61oKv8aT5z5Wv8=;
 b=BT4hBinxKgZcimJYdfDfZhGOx7gEiOyCOfSrHbjfdpghB8c21gKXFvuQU/W1qiZCu6
 fjgEaMg3JT1QRpwpnFklB+4E8dd5+zT8JMYEvn4QPsPh54KwllXR+sa9NbgazdVzstXN
 uB5ohAIuZExOn3HKI+XyvfMRAl/jDPf5lST+vZV6gDEhb+Y5WzGGafy3iK5Tz4Bp48G1
 XVpZ23N6KdwJfk+xJuSfHJC14obx1EcEAE9nrLF4nm4LanZ4wlY/PgCiDQQSiDUfZSwF
 gRXEie04RUMEUBudnttm58rZBiG4GJDe3hTc62q3GqKg0fHZpbmlIOHwj57A52QcqG+V
 E4RA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796096542; x=1796701342; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MyUQr2Ht9QYHxKawJ1EQHwCWsaym0qfY8dwh4v6ZU70=;
 b=jhWMLnJpLGvtw9R26xipRq1QyHWLokhHBOMgVaNoLLq0KGG+VfVNR4ugkxqg8sl8D4
 MJlMK+oVV0d9iRqoHNQSL9l3CsSiXBwC2w9evLeWNg96JVJ6JX4scLDLjFhgFp70UaNh
 cut1oVX6kw8ioe29ArlUTzHuGMQSw4Toex4nNDYUZxJA3zf/LwTJdTTSzKYdEn4dZTHS
 Mx3aXDM+P6sl71L4LKjUyycBjN0yYXTHDfFKMCme8DFQo6vyw48tbWtDdh9+YhQJybSJ
 XsJipUZKegjo5m+ygorFh8jcqg46rfxFQGYNFN0MPxJh720HSSyBzLltol52yhneTt+6
 LYaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796096542; x=1796701342;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MyUQr2Ht9QYHxKawJ1EQHwCWsaym0qfY8dwh4v6ZU70=;
 b=UTYDluNE7cwPk8qQtjdukZB7yd0F142dss8wwsgynIh5YYQLv3/+m1G7buDd2euN/E
 SO6bMutLf0Q8g0Y3K4B+5gMhXurG50yiyN1ZcFgJt2Co7RZPCWOI4GyEbfxAApfiFv60
 Aco7YIO519opBCAW3b0LXi2KafZGhf2K7zk4p30AHmGrpJVA1Glzwgn/XbWKHrMUztt6
 NSWPYWWjiXPiv827yE99a0y7ws4DhLzq3dxKLOu2UIObGdoNUm7fELNd3PKr5Ni+i+Kv
 Of1oFV+b3ZrNjlvmEaOBWiZf/7100rPgnFRTzD/nwZrKBISQwSgYelXJ85nDyjdVOyDN
 J9jw==
X-Gm-Message-State: APuU4Z/BcC/GiL1bViu93MVt5Xwpfu5TC3nQb4g32iOoxZ2/WPGRVjNG
 26sRQk79zFaq64dVC7Vxhm82mHkqD9HzaNoeE/zIoaLPN5CxzqG0t60h+EHN/lhHRrEqVTrqXNv
 zsYAMUuPPZIFCYtv8BESuO9+OlINjWpI=
X-Gm-Gg: AZFdTZe2RiJ1XD1Ffjgfj2Njh7iPP7F7092EMfGnPmnBtlF9PoUQKnxFQzjta+siijf
 npKiJ1wUDd6WjzSS8j7GplKFW9XBVWVoZN4SYH0LkxKFTskyHHaUSGQxNPTdasm6kRehZwNog1V
 xLBsHbeoYfOvXBsuNoZenv+5OVrqA3DAGbrjD6697G08H6d45Ha61u7puqM6lqiKd5U3Qw1BdYg
 +t9FHKvlWUIXpuPBGS2yqe8lRm2ndOcYNf1Yi8H4VxTypZqIFZHDJ4jhfdgG8vezhG+db9fjRQe
 m5GUSgMffiUSNF6H/h06WDHkbQALTvKzEfyINPUx4eY87yeFMokiLKcFArnU3t2aY0U2Xdnqob3
 I/KAR9H+mn3n6D9JSHggvkrjvpL9/9bUQXyCHk2WWoFrc6D+WjzkBwCZXfAIlnab5yys=
X-Received: by 2002:a05:690e:13c6:b0:67c:58f1:80b0 with SMTP id
 956f58d0204a3-67df44b77acmr11737109d50.80.1796096542229; Mon, 30 Nov 2026
 19:42:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-pci-bridge-resettable-v1-0-cdf15c9252c5@gmail.com>
 <20261127-pci-bridge-resettable-v1-3-cdf15c9252c5@gmail.com>
In-Reply-To: <20261127-pci-bridge-resettable-v1-3-cdf15c9252c5@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:42:12 +0800
X-Gm-Features: Aa3M54pFb00_Is3U0GMOX3MziXHqaDv5F9z3JW2QK6bJPMOMLyZett6awBlDQiI
Message-ID: <CAEUhbmUqeb-XeErNYXGiRns5tpFZPOBa-7hi6uA=pZXGgr4s_w@mail.gmail.com>
Subject: Re: [PATCH 3/4] hw/pci-bridge: Convert xio3130_downstream to
 Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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

On Sat, Nov 28, 2026 at 6:36=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() in
> xio3130_downstream.c with the ResettableClass hold phase.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/pci-bridge/xio3130_downstream.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

