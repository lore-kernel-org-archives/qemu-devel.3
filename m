Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006D4606A322
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V9TqLv7C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVme-0006wV-BD; Fri, 04 Dec 2026 11:05:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVmc-0006vA-3D
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:05:14 -0500
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZVma-0000Ve-HW
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 11:05:13 -0500
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b60548d721so7855617b3.2
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 08:05:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400310; cv=none;
 d=google.com; s=arc-20260327;
 b=EaERKiikkk6FgR32BfX72G8BroxEPxO73ASkTE0hAcXfo8zqIcJZThUIz/i1EWjzHA
 D2B/6Bj/QTEkA2OqTS2zpKHPq/0k+rKvhUedQp2FNfdTumhnPfV0AEeATvt+VdX1Tr7f
 8il2hMxSxGED2yG/C+eiNRF4z2alTeq54OPg+U2VYPMuUCfwVjiRWUpo7f5pMfwIJVX6
 kgGaGZITSq3JH8DBjv38fpeC6Wwv/j9Ovr+cfhvePdGK01R7Eu6GX9eJa9LiS14b2eTO
 Xv1cOKdmNfuZcdYP6W/HQTBsBU+kai1mrJds3pduvkpqvlWf2bq+e4OenmHzVicwHBSJ
 9oPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=u1hSOQ43Yc4FQClyA5V//K4al6dPtiGTTk2BouKvTEM=;
 fh=09volXtoA7lRlLSK4qHYRwBZ6JU2vPAwUv5IpGdJXDI=;
 b=QdBgX8mvwFVUse73cJv9yTIBAbaYNCpcwK6LBs4vDHN2zgzKgVCHZR5lgeZMeO88gR
 B/37FI1HD9gXmq72Rqwl6rg5y78B49bF3sSu6vogJ/1lPOEYrhTVUQfVHMaW7CsoO2BE
 aussbBO9BPzGWY4gxAbx6FUxYWgPu0oWeEeHL11XkqIRNTJqEfv0vabGggUN+a5UiLnd
 vzmjL69NZujo/BVCaqcCCBmFbcYRe4RM9Gn234H5JO4Rtb65D6E0yIaEgkfW+s/Jtadg
 ZisL7AWsP3ZkAoJHT7iTiiccPVEncwu6nZqSuGcep1Z7hyAGrDTesgR0TbeJWSfskHVk
 kDzg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796400310; x=1797005110; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=u1hSOQ43Yc4FQClyA5V//K4al6dPtiGTTk2BouKvTEM=;
 b=V9TqLv7CoGpm3RvSdse61RVwUV5dJ+vXq8PGk/mjHsmGoYzAXzwQLyHjWPCoNPpCxk
 4qQlxc9oqv/DE9QUjmr16kQlK2nAm2ilIueGHmLe3zB1wMP7ZjY9ut7lUIzBQ6T8vcct
 tsBq63QDDKz4ymamFRprEEwSvYDWty3kDuzz8Qe0vO+rKHSSkOfb7+MirmyDbnr8jFW6
 ZKsoGkXSTiEkEEuTnGxM7bCa0y9poJMaDsVHFKewfmky9I2YSzvIVCSW5+zdDkPF/xSn
 TF9TjKIcr7Z4kmf2HwFC4oe9cVccFmeEjgNbTXj3WM3olyQuk63GV5ZJfkS0FiL9HzL7
 fy6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400310; x=1797005110;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=u1hSOQ43Yc4FQClyA5V//K4al6dPtiGTTk2BouKvTEM=;
 b=TB0BzkQtBK+RCf3S6xRmck5vs4Y+eM/kcHG1GSaMtjPZGIV+jClbSgH2PV+Btvtdm+
 374bL0f62wiI3zG7FWEBx4GDt7K5D4aRGIjLckdDE0RJ374+59ZbJVBUbZJY/aWZdi+q
 mzf/O7NRHUnhWPioJp4MUM/WnXAYVyFHxpI/dvAoJDxWx+GBc8gGIWseC6zpAgnAjMFM
 R/UkGVaaSpK5ZVyrwEYHFdbQ1eKfcc1uKWjysc15panBJq1meOaumDo3iz5JhvN2gPfg
 to50kmRPFuUA3vXYWlf2MKx7bQJmqif9STtdag2gSoFLZwpjt7tvCbDSESPhcc8nEi1+
 vKjA==
X-Gm-Message-State: AB4q+uGup6yoQbvz4nJ4LMde1NLzpPt0Fl2E8vbhwu4vNNacOtnTFoff
 Ga1Zkt/P2O0hcE2KAj2FV6XXjc20uOXFmIghgeR1GrErbUBoSQ2fFwq++GtWZj4H7ttyi8UVTa4
 6duI7Nkn2ipxfm6v4PAaEYzvPMSC0pjIyxE32brP2TA==
X-Gm-Gg: AZFdTZd2gcjGkyHEapSCwRHkRn/1Gscs6bu3sjq9VmM4+WjVnto1EjSgPkazB3WS/b+
 suFqND/Qd76OANctm+lt2Wxi9OVZlcWJdmgHPnQrAH16L5/n2vpI0HWrNI+FKRbwx1RqGG1Co0G
 CZBq2UZRlPrEw5VbShYVwesIy0JLc9PvrGEg705LwMvdDQA0okKGv03tqTiPVhb74AgxCKgRJJT
 34Wtq2aOYhI80BhIfzfGxUuJ9ziy5eqJv/2HUpmq7JXjqvhOwSCzh1FA9wp8qjxlf+Xzbt2aBcm
 NrhwnIuG6V340pAOEoZoHoTXaLY+t5npqdFpL2+796emFz7UN5uGNyMl56qEijAojIkGMrw5Wc+
 o6S7BoHk7rrYs/rfwIF8Go//AzfxUC905VuuSbrBAoPfgFldUfqUjdfiaCvB2nFnkBkIgsNsds+
 9PbvQm+i+lnkKqY3WP3vqF
X-Received: by 2002:a05:690c:7409:b0:8b4:dc8e:2e6f with SMTP id
 00721157ae682-8b660ddb296mr9765137b3.63.1796400310303; Fri, 04 Dec 2026
 08:05:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204113924.2038677-1-peter.maydell@linaro.org>
 <20261204104327-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261204104327-mutt-send-email-mst@kernel.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 4 Dec 2026 16:04:58 +0000
X-Gm-Features: Aa3M54p3HXRfFh5yG-2L7PF-tbytKYf-yrgoAHjXAK5e8-ctyy2-Ug9w3lTaUSQ
Message-ID: <CAFEAcA_X43pVkqzfw8WsVrh+U_aV96PbYLYmaq==7kKyWhWLhA@mail.gmail.com>
Subject: Re: [PATCH 0/2] virtio-crypto: two easy fixes
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, "Gonglei (Arei)" <arei.gonglei@huawei.com>, 
 zhenwei pi <zhenwei.pi@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112a;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 15:44, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> On Fri, Dec 04, 2026 at 11:39:22AM +0000, Peter Maydell wrote:
> > We've decided to mark virtio-crypto as outside the security support
> > umbrella, but before I realized that I did two fixes for easy issues
> > that have been in the bug tracking system for several months,
> > so I figured I might as well send them. These are both "virtio-crypto
> > doesn't sanity check arguments from the guest and so a bogus value
> > can make it crash or assert".

> Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
>
>
> do you want to merge them now? or after release through
> my tree? I didn't plan another pull.

I don't think there's a huge hurry here, and these aren't
so important that we need to rush them into 11.2, so let's
just wait for 12.0.

thanks
-- PMM

