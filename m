Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C428C606A31A
	for <qemu-devel@archiver.kernel.org>; Sun, 20 Dec 2026 08:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XmJZmiYi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfBrn-0003uX-Bu; Sun, 20 Dec 2026 03:02:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfBrk-0003s3-BM
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 03:02:00 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <agarwaljayesh03@gmail.com>)
 id 1xfBri-00044X-Ho
 for qemu-devel@nongnu.org; Sun, 20 Dec 2026 03:01:59 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso5191765e9.3
 for <qemu-devel@nongnu.org>; Sun, 20 Dec 2026 00:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797753716; cv=none;
 d=google.com; s=arc-20260327;
 b=gt4InmRGIs+WT5cI2+4FN4Gd8oRc5+0Hc5CTHsLcJU/65Fn6Jav/bdwINZfYgKH+tx
 fK4PfR+Q07aMrPjWh5ZCtcoSZOd/VtUh9rf5e6hkFx03CzqkDe1f/9IBYI3bG/yQ20Np
 fPqbaToyaUVPLErZJ4taBU41HRD/8T775zmuaWAA8LlAQ+cf5iXl2VyxoPgja4S7AIsR
 xxdnSp0pcQ7EDsyPfglSh+skZGvm0NFiRH6memSD+neA3RPMy0K4Iub6yd4qWFUmuLDN
 8qsGZKPs/RhN5t2Col9EccilAI7pPuAU8QNZOtjW/jVTYAPxTIy/+D9V/JTQxkbZ8AuS
 ngNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=bKiFdNirE6aRBpDEmFlWDkdpGWn9GVW34OGx3olP1Dc=;
 fh=qzcrimLpjKWPZr7XtXn3axBVRRDWyEJRzbfD52CFYb4=;
 b=Q9zNSyeNUv2YmlRQQbug3T66GdaR9FCmGY/ZQjjWb03evV2giv5hGJK/5Djt7UIxW0
 30XGF23+EbO9q0SszH9yHm59EezrmDo3Y8D2Tmyq7tCD3RE6VejG6R3ymVbeEKPJacrZ
 Sg3haKuFaygQg9naSO+P5bN96rnh9+k8cfrgICXUmssk8Q7fNIyR/UBw2qeXbkryezGA
 RaaxOpbAPe0+MRMANyl6kiVlx0uwOVGpsFCQ0BuN4q50SMlG7pP+X3uX0tlW2rh3VFN4
 8wqnjI0imvaz4e/d6sj2Pdvf7z+Z20DK7WT4n2VnJfIwhp5+PjJp5OvasshWI9cRRpMx
 D5fQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797753716; x=1798358516; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bKiFdNirE6aRBpDEmFlWDkdpGWn9GVW34OGx3olP1Dc=;
 b=XmJZmiYiPjyQsCtPK4JkFXS/wEFJ0I/Qsymaca/I0PSR2gyP8Tf3vcJCAXI5mkY8Pr
 fyBWlFHGIbzcqyWTocGBbJzvPKHMHu8Fb+csbJPPc7/fbjJ9wo0gMW8UQYzlMi5miZcb
 YtdJ+784j0xfERoAIJ3M4Qf5TEAej0tm6Jk1ytRjigv7LEmhSny/40ViqOES6BkHVLrN
 nnoViOHD5GKLT/4qFA0Qn4Jz7lLCeWb6MI0y6u9shZ8Ox1p1U9NzpQiGxUHZ6wGKvi9/
 nBZceM5s9EVMVCyApjA8n17x5iSqr3GwjU8p4pp5csFj6A0vJSJxjbmHIZ5dL5z1asuh
 NX/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797753716; x=1798358516;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bKiFdNirE6aRBpDEmFlWDkdpGWn9GVW34OGx3olP1Dc=;
 b=FODSR8wyNqgDFTgIu+kIjeukxqADlaFGd7NdYV3Pg1/fbdTF78+w39lCoVBzyNNcZ/
 50+jUK636X/97chHJOMaIsOufxu9KCsr6c4y/XpVSi5CBDvKIV68BRTGfiUF4Yyr6Ect
 0PIiZsTNGtFop9Dxk9vj5eYpkdLtTW6rc8LnA8tT5RBDPLXCptNTMoedW1ZbqTb1z9ZK
 vVnA52uvLVIkPR+jUKCMj/h3gxFwGdunIPpdxHEpNFx4z2bGp3cZZx1N1z1cjWmLRSVZ
 VFZp99caksGnMqRkxTDb7lgpYyLxCPwUZrW1glmivv3GnHH2At1I0bxnmYwb7NUjHKlV
 WU1w==
X-Gm-Message-State: AB4q+uEx0F2A9zqk+TztnqvZ2RQ8apv96hp7a+7xOvQGtdTo3dgSrOOv
 O0a9JYor+Zlx3AZNkV7WdA0Phs+ghK/cQk/7gmQVkPUnsvvxOhQ/3iwW9BGjd+R5fydiOvoot4p
 amG61uce2ET2rTLPO0ysPuBLRlS7p8yNTzCe/mdg=
X-Gm-Gg: AZFdTZdsU7oeJhomghV0adywOF1VE7P0y+wilEQi14vKeRxmtYR4er8R/BToE5OQYiC
 IlDswZoJZG88SVEl1tOxQG4cIhMay+8uRacYJo78Y9xo4Vs5z4/yPabH70lMr7jopL+2kVkQoeF
 DBjmL+kqC+WHGJ/BcUkvqrJwzGYHmPGGsOu3Ei0I81NhjDyszrGQ6O2jcv/UFi5SBFPEk3pcNi9
 DLAemz9Qs4tB1M5xAShd4xDcr7hI+WdHqhAHBphBSQsAXnKJG8s9h3brC/JdevAWM7TCxnSxM93
 ZE/iDoALHIPK2zoZa4VsEHYurGnRH8/7LvmbaIuIg6pd5ieWb2w4XYAUIkjaJ4sbJ1ePmrsUUjP
 CL2XP/XMqP7KbcS/kOV8MCc7LfZeX1bHxR3CEe+qnZm9uBXEOYyJylxN6pgo8cnso6TavRJUhvh
 xDzoUT
X-Received: by 2002:a05:600c:6308:b0:4bd:b775:74e8 with SMTP id
 5b1f17b1804b1-4bdb7757795mr34792985e9.12.1797753715531; Sun, 20 Dec 2026
 00:01:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220073834.11619-1-agarwaljayesh03@gmail.com>
In-Reply-To: <20261220073834.11619-1-agarwaljayesh03@gmail.com>
From: Jayesh Agarwal <agarwaljayesh03@gmail.com>
Date: Sun, 20 Dec 2026 13:31:43 +0530
X-Gm-Features: Aa3M54qgQvq-dv5RnWwSVVEccROTvxDKgLyeLfu25tsgv6Am-AUwmJV2Q-Q2n8M
Message-ID: <CAKUa1oEqLWpip-i9-TwX3xwi_Z+3=Rx+jMOdj_gyES9-y9ZKpQ@mail.gmail.com>
Subject: Re: [RFC PATCH] hw/arm/bcm2838: Route UART0 and mboxes interrupts to
 legacy controller
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, philmd@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=agarwaljayesh03@gmail.com; helo=mail-wm1-x329.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 at 13:08, Jayesh Agarwal <agarwaljayesh03@gmail.com> wrote:
> This RFC patch does that for uart0 and the mailbox only.
> Is it what you meant by an array of splitter objects and a
> data driven loop? If the design is approved, I will apply
> this method to fix other devices as well, which are
> aux/uart1, sd host, mphi, usb otg(dwc2).

This list was incomplete. The devices RNG200,
EMMC/EMMC2 and DMA channels 0-10 also
have the same issue. Their legacy wiring is in
bcm2838_peripherals_realize(), and I will
convert them too if the approach is fine.

Thanks
-- Jayesh

