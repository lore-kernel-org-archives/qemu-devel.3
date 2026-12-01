Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AFA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 03:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+h5J1ow
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYEts-0007bs-DG; Mon, 30 Nov 2026 22:51:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEtq-0007Yy-OX
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:51:26 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEtp-0006gv-ED
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 22:51:26 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso12746779d50.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 19:51:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796097084; cv=none;
 d=google.com; s=arc-20260327;
 b=sb/iIpK4+Qm7MfxA1uuGZrH7il8Chy781N0nCig6E/UG0AWOlhK6c55PxgMKkZ/+E4
 pddIGV00OuNIBtAfKR3WrGq/v49VcjZokV8LZM4l/h4JpBRmB+O0v/NOAq88At2cyM53
 k3JKY60CcFQRwfUq/zlkAscb44i1nlgVCeHFGYu5IsYJpETIbWPrqaN5n7KOblVqxp4V
 Lcqh9qFtYS/K1Zp/8VjJ0xNkPVMnXFsraGdLKyPNsXqMq6IXayUvBW8ZC4hGcqfHSKRZ
 2I+PJgNx7ND4CyDo1ZBTiYfPrRdE4hYqaNjDcB5qY+y/icSIvcFWIJGuU+d0mB+OSKhg
 uekw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=STFB2tUukbO+4z0wwvqiAPRll72IybvtdDU7TVMnQKk=;
 fh=4FjM20+NOfAx88KLWaIYhAJrgJW+hR7P6yuQSuuOVc0=;
 b=MEA9rKA4pjKxllcqEAf1p/yvGcL43SRSNg8t9R6rOHKywDXpD8auQ3vNIKy1yt65WA
 4zlfyeOVFdyi3GWyZIpyb6ozk2cCiZMSnA7JSPPu5ZTPbTbed8MPDWWy75t+dJ7oBovJ
 8Y6g0V0QIZdJ6vOlT1QrfSdMcVRIJBuFGgiJMUqCF3Rnr40zCT03u2FduWOR2T7hh007
 dPRLsQ55M1kAE5xR3zGwJJwtzNW/VlOr6WEEMRuwQNP6LPG+Qdux+hxaw86bryGNSQ0F
 Eujflm9vKFPaKGWLgbx6rCB95D5vQgztOz76lQ7KLxwdS9lADDNf84/Q2xCvnNzKJ1iA
 NruQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796097084; x=1796701884; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=STFB2tUukbO+4z0wwvqiAPRll72IybvtdDU7TVMnQKk=;
 b=a+h5J1ow8ZdxFO6sm3IBfxjscbjTj4AeSzBoevWJbkxP0YR7Yhi/4n/XqBcqsWrn4u
 BRp+k8BEK8csbEXKchDjcHMKWD4XIdJfpGNJzwMiyIjvB7cVCxABbi/0i8UKO37wdekR
 KxPpil85gB/LSlm5Bbl2CQdvatADiQknYOwaawpoh9WRsSekrE9BJUeaN+2E4HX7cHNP
 6e9ZIrgKZPAOs0jL94DlP1rS8jA2IGgq+1c9sXI5W85EjWcfWY+YYItzH2lvWVpBbDre
 18aEtnNR9Jvj23NancMIEEONqYfmw2e9MinQkLH6IlOQXFo7cT5yI0c7Ci3QJIsCMZXQ
 qw1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796097084; x=1796701884;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=STFB2tUukbO+4z0wwvqiAPRll72IybvtdDU7TVMnQKk=;
 b=HzY3Mbm2XcGL+k0vdcHV5Ms/+jCTLNrzKd5UktBcbVinV5gNcohoAEYFuz1Na6DH3w
 FDx/toeaKLelgj4tRl9UjN1CYsELYJnKUT/emsbPLO8dod/eZHxSCFvRNwEUDwfqD+Dg
 gVGDIdlNhojagezNAO5zQ1mZsgKb/SUDGvk0nqZaXd2wPZP3opBO9kYDkaRVf31ab2Ep
 bnMOrnXnSbjQYxZdVmo9pWGiG8ioGB5SJxXza/do+61wHkdlKuqgB1ZTa1xSvyahxieQ
 C+fp6YHh78OSGEi9DkvXMxhOlDYzBt+aBH21QXqDQEyqQQOtFQ3opJ4IDQZtw8GMHiNt
 g96w==
X-Gm-Message-State: APuU4Z8oxOMT+DNeoiQq5sdMx+NIyPKhYt5xHmVSc8BWfQCkg6IXkMcZ
 zWD+ma/V6Y2ZbAtHPZFhiVNS9NWcIhng8hdhpZwnTaV2SivrgkJQ3KOSC40g048yHYJSI5ptJ2q
 BVb4soNPfC70qkNS0yYI/sQzvP4yrMxw=
X-Gm-Gg: AZFdTZeGgG7xJBuMwZp9plVXb35A/wVb3pRgGVya5y80meLyIQiu507jTq8oDqe4S+Y
 S12ebod/IsZZU3eN+vwKM7rpiZ7cATl4aEpseFZb/8VaV0NYhaEELsmXnUYB1pnjUHsBK1DhTJp
 wJfmp6LDMXX6AInLpwlfyVOYAGudysnqkolGicReW+sFvb6wvJXskNZKtVucVEbQNSCRSpICrCS
 9KmIU9WxU3Pdu9bC03V204pADr+t7zNq5O3NjsaFhBR7TdnaWcsfHWIVN1eWzv62x+qdet+ejkm
 uz/5QJEANbhMj7Q4YfTkUGBgNfSk28FObSInVb3f2Ly/XvTWWdK+RRBuvqcQpDAplzFDqMiGwIU
 7kGzRtiomkdded6zFsOEobCcVEP8jc5KJmNmh7hTbDOxdkEOZWGR6oj0aYsCyhlpUHOI=
X-Received: by 2002:a05:690e:c86:b0:67d:bcce:d615 with SMTP id
 956f58d0204a3-67dec41f405mr15854217d50.10.1796097084121; Mon, 30 Nov 2026
 19:51:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-nvme-resettable-v1-1-55f35dad862d@gmail.com>
In-Reply-To: <20261129-nvme-resettable-v1-1-55f35dad862d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:51:13 +0800
X-Gm-Features: Aa3M54qscOSKqTi1uDphaIvPOEXypyjOdVUOenpAAkKwIgLPf04h5MAOVKDgNUI
Message-ID: <CAEUhbmUU2i01yhDSZib248A-bMWAKFkQN94_2BfH2=jaUFebeQ@mail.gmail.com>
Subject: Re: [PATCH] hw/nvme/ctrl: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>, 
 Klaus Jensen <its@irrelevant.dk>, Jesper Devantier <foss@defmacro.it>,
 qemu-block@nongnu.org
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

On Sun, Nov 29, 2026 at 4:17=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the three-pha=
se ResettableClass interface by setting phases.hold directly, as TYPE_PCI_D=
EVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/nvme/ctrl.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

